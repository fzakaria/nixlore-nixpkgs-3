From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: fix build
Date: Tue, 13 Mar 2018 00:33:32 +0000
Message-ID: <36822.c372507102@nixpkgs.nixlore.dev>
In-Reply-To: <36822@nixpkgs.nixlore.dev>
References: <36822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36822#issuecomment-372507102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36822&attempt_id=402ade23-2d36-456d-b2bc-410f8f4534a0)

Attempted: rush

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-rush-1.8.drv-0/rush-1.8'
make[1]: Leaving directory '/private/tmp/nix-build-rush-1.8.drv-0/rush-1.8'
/nix/store/5rhfk23ikm2frd0phq3kwg6r02padbvv-rush-1.8
post-installation fixup
gzipping man pages under /nix/store/5rhfk23ikm2frd0phq3kwg6r02padbvv-rush-1.8/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rhfk23ikm2frd0phq3kwg6r02padbvv-rush-1.8/bin  /nix/store/5rhfk23ikm2frd0phq3kwg6r02padbvv-rush-1.8/sbin
patching script interpreter paths in /nix/store/5rhfk23ikm2frd0phq3kwg6r02padbvv-rush-1.8
moving /nix/store/5rhfk23ikm2frd0phq3kwg6r02padbvv-rush-1.8/sbin/* to /nix/store/5rhfk23ikm2frd0phq3kwg6r02padbvv-rush-1.8/bin
```
