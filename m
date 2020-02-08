From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Sat, 08 Feb 2020 03:55:03 +0000
Message-ID: <66366.c583699652@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-583699652
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, I use fish as a shell but I tried in bash and get a similar errors

```
mudrii@p53-nixos ~ $ python --version
Python 3.7.5

mudrii@p53-nixos ~ $  python -m venv testenv
Error: [Errno 13] Permission denied: '/home/mudrii/testenv/bin/activate.csh'

mudrii@p53-nixos ~ $ echo $0
bash

mudrii@p53-nixos ~ $ source /home/mudrii/testenv/bin/activate.csh
bash: alias: deactivate: not found
bash: alias: `test $?_OLD_VIRTUAL_PATH !': invalid alias name
deactivate: command not found
setenv: command not found
setenv: command not found
bash: /home/mudrii/testenv/bin/activate.csh: line 38: syntax error: unexpected end of file
```
is it only me getting this errors?
