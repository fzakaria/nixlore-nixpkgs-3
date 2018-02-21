From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Wed, 21 Feb 2018 01:56:52 +0000
Message-ID: <35162.c367187893@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-367187893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=3e245084-df40-4648-83a2-0c2857669623)

Partial log (click to expand)
```
    stdout=subprocess.PIPE, close_fds=True)
  File "/nix/store/zdv1nxsi1k614dlnkcgq74cnbmfnq8w0-python3-3.6.4/lib/python3.6/subprocess.py", line 709, in __init__
    restore_signals, start_new_session)
  File "/nix/store/zdv1nxsi1k614dlnkcgq74cnbmfnq8w0-python3-3.6.4/lib/python3.6/subprocess.py", line 1344, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'pbpaste': 'pbpaste'
ERROR: could not load /private/tmp/nix-build-python3.6-cmd2-0.8.0.drv-0/source/tests/conftest.py

builder for '/nix/store/gp0d7x1gjxbc6v65wbgr12nskcb1a0mg-python3.6-cmd2-0.8.0.drv' failed with exit code 4
error: build of '/nix/store/2rdb88wwaj12agk5fj51hzq0qmnz9pmr-python2.7-cmd2-0.8.0.drv', '/nix/store/gp0d7x1gjxbc6v65wbgr12nskcb1a0mg-python3.6-cmd2-0.8.0.drv' failed
```
