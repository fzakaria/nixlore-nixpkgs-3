From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.argparse: init at 1.4.0
Date: Tue, 28 Jan 2020 16:30:03 +0000
Message-ID: <78672.c579336496@nixpkgs.nixlore.dev>
In-Reply-To: <78672@nixpkgs.nixlore.dev>
References: <78672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78672#issuecomment-579336496
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell --pure -p python3

[nix-shell:~]$ python
Python 3.7.5 (default, Oct 14 2019, 23:08:55)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import argparse
>>>
```
