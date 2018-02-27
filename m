From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdas: 0.4.4 -> 0.4.5
Date: Tue, 27 Feb 2018 15:27:15 +0000
Message-ID: <35876.c368915860@nixpkgs.nixlore.dev>
In-Reply-To: <35876@nixpkgs.nixlore.dev>
References: <35876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35876#issuecomment-368915860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35876&attempt_id=0b83ec27-94bb-483f-b527-0bae29488681)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5/man to /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5
shrinking /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5/bin/mpdas
gzipping man pages under /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5/bin 
patching script interpreter paths in /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5
checking for references to /tmp/nix-build-mpdas-0.4.5.drv-0 in /nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5...
/nix/store/57kxxdmzd8k758sj5fsc430cq54dzr4f-mpdas-0.4.5
```
