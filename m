From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Wed, 21 Feb 2018 00:50:49 +0000
Message-ID: <35162.c367175041@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-367175041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=d1b7edbf-427a-4344-a6bd-eddb00052caf)

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/wvkcinqahmns81hbgzfqjcrdn52k5m6l-python2.7-six-1.11.0/lib/python2.7/site-packages (from cmd2==0.8.0)
Requirement already satisfied: pyparsing>=2.0.1 in /nix/store/sib95i55iq4m0pd8c7824zhflibyy31r-python2.7-pyparsing-2.2.0/lib/python2.7/site-packages (from cmd2==0.8.0)
Installing collected packages: cmd2
Successfully installed cmd2-0.8.0
/private/tmp/nix-build-python2.7-cmd2-0.8.0.drv-0/cmd2-0.8.0
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a879z6g48v59lihbvdjac6kv3xx0h1nc-python2.7-cmd2-0.8.0/lib
patching script interpreter paths in /nix/store/a879z6g48v59lihbvdjac6kv3xx0h1nc-python2.7-cmd2-0.8.0
/nix/store/a879z6g48v59lihbvdjac6kv3xx0h1nc-python2.7-cmd2-0.8.0
```
