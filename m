From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptoverif: 1.22 -> 1.28
Date: Mon, 26 Feb 2018 02:35:45 +0000
Message-ID: <35596.c368373552@nixpkgs.nixlore.dev>
In-Reply-To: <35596@nixpkgs.nixlore.dev>
References: <35596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35596#issuecomment-368373552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35596&attempt_id=2da96d11-ecab-4780-a9ad-985017b168d9)

Partial log (click to expand)
```
and may change in future versions. (See manual section 8.5)
File "main.ml", line 175, characters 17-33:
Warning 3: deprecated: String.uppercase
Use String.uppercase_ascii instead.
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3iaxrmfd5114k9s9ssm2saksvkag0v4-cryptoverif-1.28/libexec  /nix/store/p3iaxrmfd5114k9s9ssm2saksvkag0v4-cryptoverif-1.28/bin
patching script interpreter paths in /nix/store/p3iaxrmfd5114k9s9ssm2saksvkag0v4-cryptoverif-1.28
/nix/store/p3iaxrmfd5114k9s9ssm2saksvkag0v4-cryptoverif-1.28
```
