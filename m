From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Fri, 15 May 2020 06:12:56 +0000
Message-ID: <66366.c629049418@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-629049418
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really annoying.

```
Using base prefix '/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7'
New python executable in /tmp/xxx/bin/python3.7
Also creating executable in /tmp/xxx/bin/python
ERROR: The executable /tmp/xxx/bin/python3.7 is not functioning
ERROR: It thinks sys.prefix is '/nix/store/hdy9m0sfn8fcww97lhfrkirj1ba947zm-python3-3.7.7-env' (should be '/tmp/xxx')
ERROR: virtualenv is not compatible with this system or executable
```
