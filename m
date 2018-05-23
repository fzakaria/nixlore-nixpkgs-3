From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: 1.11 -> 1.12
Date: Wed, 23 May 2018 09:12:23 +0000
Message-ID: <40955.c391277930@nixpkgs.nixlore.dev>
In-Reply-To: <40955@nixpkgs.nixlore.dev>
References: <40955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40955#issuecomment-391277930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40955&attempt_id=36343392-09cc-4c46-8015-ce83f0967315)

Attempted: redshift

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12
shrinking /nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12/bin/.redshift-wrapped
gzipping man pages under /nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12/lib  /nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12/bin
patching script interpreter paths in /nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12
/nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12/bin/.redshift-gtk-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12...
wrapping `/nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12/bin/.redshift-gtk-wrapped'...
/nix/store/bnj31fhzr2cdq66kq95wg49sfvyggh19-redshift-1.12
```
