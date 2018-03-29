From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radamsa: 0.4 -> 0.5
Date: Thu, 29 Mar 2018 17:43:30 +0000
Message-ID: <38056.c377315877@nixpkgs.nixlore.dev>
In-Reply-To: <38056@nixpkgs.nixlore.dev>
References: <38056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38056#issuecomment-377315877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38056&attempt_id=850e765a-1537-4145-88f9-22de7721ff8e)

Attempted: radamsa

Partial log (click to expand)
```
mkdir -p /nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5/bin
cp bin/radamsa /nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5/bin
mkdir -p /nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5/share/man/man1
cat doc/radamsa.1 | gzip -9 > /nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5/share/man/man1/radamsa.1.gz
post-installation fixup
gzipping man pages under /nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5/bin
patching script interpreter paths in /nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5
/nix/store/zvb5jp7c5b7hch0k6cpnanxx8nswkks0-radamsa-0.5
```
