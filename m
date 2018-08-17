From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: 2.0.0 -> 2.1.0
Date: Fri, 17 Aug 2018 08:03:09 +0000
Message-ID: <45210.c413789868@nixpkgs.nixlore.dev>
In-Reply-To: <45210@nixpkgs.nixlore.dev>
References: <45210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45210#issuecomment-413789868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45210&attempt_id=46ec0efb-6a03-4a46-b87a-1d6523bb2316)

Attempted: infiniband-diags

Partial log (click to expand)
```
/nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/ibhosts: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/ibswitches: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/check_lft_balance.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
/nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/ibidsverify.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
/nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/dump_lfts.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/dump_mfts.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0...
wrapping /nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/ibfindnodesusing.pl
wrapping /nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0/bin/ibidsverify.pl
/nix/store/pzxgl8nbdpp8xakhghrhc67r2wmx184r-infiniband-diags-2.1.0
```
