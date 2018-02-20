From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-client: init at 0.1.6
Date: Tue, 20 Feb 2018 19:00:01 +0000
Message-ID: <33996.c367082117@nixpkgs.nixlore.dev>
In-Reply-To: <33996@nixpkgs.nixlore.dev>
References: <33996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33996#issuecomment-367082117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33996&attempt_id=20ec0273-d6bf-4990-b722-fc278bf317cd)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16/man to /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16
shrinking /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16/bin/acme-client
gzipping man pages under /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16/bin 
patching script interpreter paths in /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16
checking for references to /tmp/nix-build-acme-client-0.1.16.drv-0 in /nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16...
/nix/store/nrvlkp096sj11m272h82v2q61nnsr600-acme-client-0.1.16
```
