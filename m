From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 18.6b4 -> 18.9b0
Date: Sat, 06 Oct 2018 13:11:45 +0000
Message-ID: <47914.c427572618@nixpkgs.nixlore.dev>
In-Reply-To: <47914@nixpkgs.nixlore.dev>
References: <47914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47914#issuecomment-427572618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47914&attempt_id=db78cdd7-c9e8-4788-b0c6-6dce5ab53ebc)

Attempted: python36Packages.black, python36Packages.pyls-black

Partial log (click to expand)
```
Successfully installed pyls-black-0.2.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/njs2zklhybxp9z4xabg5y0f2vbj4nr8a-python3.6-pyls-black-0.2.1
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/njs2zklhybxp9z4xabg5y0f2vbj4nr8a-python3.6-pyls-black-0.2.1/lib
patching script interpreter paths in /nix/store/njs2zklhybxp9z4xabg5y0f2vbj4nr8a-python3.6-pyls-black-0.2.1
checking for references to /build in /nix/store/njs2zklhybxp9z4xabg5y0f2vbj4nr8a-python3.6-pyls-black-0.2.1...
/nix/store/gvs0w0fsg4iiiv1l7cva30bf98ikvsan-python3.6-black-18.9b0
/nix/store/njs2zklhybxp9z4xabg5y0f2vbj4nr8a-python3.6-pyls-black-0.2.1
```
