import argparse
import os
from utils import *
from typing import Dict, List
from tqdm import tqdm

clang_commands = ['field_access']

def get_field_access_executable():
    configured = os.environ.get('FIELD_ACCESS_BIN')
    if configured:
        return os.path.abspath(configured)

    repo_root = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
    return os.path.join(repo_root, 'clang-parser', 'build', 'field_access')

def main(src_dir, save_dir, target_bin):
    field_access_executable = get_field_access_executable()
    for f in get_file_list(src_dir):
        if not f.endswith(".c"):
            continue
        if target_bin and not f.startswith(target_bin):
            continue

        for c in clang_commands:
            target = f.replace('.c', '')
            command = f"{field_access_executable} {os.path.join(src_dir, f)} {os.path.join(save_dir, c, target+'.json')}"
            print(command)
    
        
        
if __name__=='__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('src_dir')
    parser.add_argument('save_dir')
    parser.add_argument('--bin', required=False, default=None)


    args = parser.parse_args()

    main(args.src_dir, args.save_dir, args.bin)



