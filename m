From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 159 -> 160
Date: Fri, 17 Aug 2018 06:08:12 +0000
Message-ID: <45192.c413767336@nixpkgs.nixlore.dev>
In-Reply-To: <45192@nixpkgs.nixlore.dev>
References: <45192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45192#issuecomment-413767336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45192&attempt_id=389932c9-49c1-4882-9478-fc4223cd7c17)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/etc/mcelog/page-error-post-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/etc/mcelog/page-error-pre-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160...
moving /nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/sbin/* to /nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160/bin
/nix/store/ijk7anbym02alql7k9fpsgdkaqi57w3f-mcelog-160
```
