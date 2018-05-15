From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-{ups,nwc}-health: update to release versions
Date: Tue, 15 May 2018 21:18:09 +0000
Message-ID: <40541.c389316705@nixpkgs.nixlore.dev>
In-Reply-To: <40541@nixpkgs.nixlore.dev>
References: <40541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40541#issuecomment-389316705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40541&attempt_id=b52b1c39-7a29-4517-8ee2-08665be7ef36)

Attempted: check-ups-health

The following builds were skipped because they don't evaluate on x86_64-darwin: check-npc-health

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-check_ups_health-2.8.2.2.drv-0/check_ups_health-2.8.2.2'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-check_ups_health-2.8.2.2.drv-0/check_ups_health-2.8.2.2'
make[1]: Leaving directory '/private/tmp/nix-build-check_ups_health-2.8.2.2.drv-0/check_ups_health-2.8.2.2'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h03z454khd7qp9zsbd9fkgh2bzqxccfj-check_ups_health-2.8.2.2/libexec  /nix/store/h03z454khd7qp9zsbd9fkgh2bzqxccfj-check_ups_health-2.8.2.2/bin
patching script interpreter paths in /nix/store/h03z454khd7qp9zsbd9fkgh2bzqxccfj-check_ups_health-2.8.2.2
/nix/store/h03z454khd7qp9zsbd9fkgh2bzqxccfj-check_ups_health-2.8.2.2
```
