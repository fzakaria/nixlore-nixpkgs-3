From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Fri, 18 May 2018 19:09:20 +0000
Message-ID: <40725.c390304371@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-390304371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40725&attempt_id=b4c5e693-c0f9-4075-94f6-29f170197a85)

Attempted: autojump

Partial log (click to expand)
```

Please restart terminal(s) before running autojump.

post-installation fixup
gzipping man pages under /nix/store/9i6maxr6zqb6m5xi7s8ly00jkfwpwac2-autojump-22.5.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9i6maxr6zqb6m5xi7s8ly00jkfwpwac2-autojump-22.5.1/bin
patching script interpreter paths in /nix/store/9i6maxr6zqb6m5xi7s8ly00jkfwpwac2-autojump-22.5.1
/nix/store/9i6maxr6zqb6m5xi7s8ly00jkfwpwac2-autojump-22.5.1/bin/autojump: interpreter directive changed from "/usr/bin/env python" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python"
/nix/store/9i6maxr6zqb6m5xi7s8ly00jkfwpwac2-autojump-22.5.1
```
