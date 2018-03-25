From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debian-devscripts: add dpkg to PATH
Date: Sun, 25 Mar 2018 09:20:26 +0000
Message-ID: <37755.c375956504@nixpkgs.nixlore.dev>
In-Reply-To: <37755@nixpkgs.nixlore.dev>
References: <37755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37755#issuecomment-375956504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37755&attempt_id=82eba883-6217-45a1-a296-703b3b779c13)

Attempted: debian-devscripts

Partial log (click to expand)
```
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.dep3changelog-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.debcheckout-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.dcontrol-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.build-rdeps-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.chdist-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.rc-alert-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.debrepro-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8/bin/.namecheck-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-debian-devscripts-2.16.8.drv-0 in /nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8...
/nix/store/cylycrrrg90qadjx8zkfism9q9r0cl5d-debian-devscripts-2.16.8
```
