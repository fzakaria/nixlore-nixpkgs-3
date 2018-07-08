From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan: 2.6.0 -> 2.7.0
Date: Sun, 08 Jul 2018 22:27:28 +0000
Message-ID: <43223.c403322163@nixpkgs.nixlore.dev>
In-Reply-To: <43223@nixpkgs.nixlore.dev>
References: <43223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43223#issuecomment-403322163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43223&attempt_id=58ae1f85-a91f-4289-9f8e-6864d870deb7)

Attempted: kea, powerdns, neopg, botan2, biboumi

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/kf550hgh5aq00vj7pda4vf6fby1fxr1l-kea-1.3.0
/nix/store/kf550hgh5aq00vj7pda4vf6fby1fxr1l-kea-1.3.0/sbin/keactrl: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/kf550hgh5aq00vj7pda4vf6fby1fxr1l-kea-1.3.0/sbin/kea-admin: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kf550hgh5aq00vj7pda4vf6fby1fxr1l-kea-1.3.0...
moving /nix/store/kf550hgh5aq00vj7pda4vf6fby1fxr1l-kea-1.3.0/sbin/* to /nix/store/kf550hgh5aq00vj7pda4vf6fby1fxr1l-kea-1.3.0/bin
/nix/store/kf550hgh5aq00vj7pda4vf6fby1fxr1l-kea-1.3.0
/nix/store/7r7i3557bx5hbyjm1whkgqphcrsj1j0s-powerdns-4.1.3
/nix/store/vy2ydvymb0cr6wr91fjs6v2sz8d2llnb-neopg-0.0.4
/nix/store/v9w1ibh37dd0g7djnp594vws7klvik21-botan-2.7.0
/nix/store/8rnfz5s30n4gg6rbkh0wjsasyh8qr4j6-biboumi-7.2
```
