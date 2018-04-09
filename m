From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pipenv: 10.1.2 -> 11.9.0
Date: Mon, 09 Apr 2018 17:11:30 +0000
Message-ID: <38655.c379825398@nixpkgs.nixlore.dev>
In-Reply-To: <38655@nixpkgs.nixlore.dev>
References: <38655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38655#issuecomment-379825398
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs a better hack...

```console
$ pipenv --python pypy
Creating a virtualenv for this project…
Using /nix/store/8zq58g972iyir1pb8bxpx1j0rv0lxsh4-pypy-5.10.0/bin/pypy (2.7.13) to create virtualenv…
⠋/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/bin/python3.6m: Error while finding module specification for 'pipenv.pew' (ModuleNotFoundError: No module named 'pipenv')
```
