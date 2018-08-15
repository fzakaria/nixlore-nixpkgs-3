From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Wed, 15 Aug 2018 08:58:47 +0000
Message-ID: <39125.c413136955@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-413136955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=61443f5b-f2e7-42c3-afb5-bc6e44aeb2f5)

Attempted: libharu, libiodbc, saga, saga_2_3_2, vigra

Partial log (click to expand)
```
gzipping man pages under /nix/store/grpkas9pz7lg5j96dv4pmg7pbi7awh5f-saga-6.3.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/grpkas9pz7lg5j96dv4pmg7pbi7awh5f-saga-6.3.0/lib  /nix/store/grpkas9pz7lg5j96dv4pmg7pbi7awh5f-saga-6.3.0/bin
patching script interpreter paths in /nix/store/grpkas9pz7lg5j96dv4pmg7pbi7awh5f-saga-6.3.0
checking for references to /build in /nix/store/grpkas9pz7lg5j96dv4pmg7pbi7awh5f-saga-6.3.0...
/nix/store/hvih176gwhijnpd9lk6ldawgl8qjq3lz-libharu-2.3.0
/nix/store/1hc2fdcr278p7339cbsiwsmi86l42xip-libiodbc-3.52.12
/nix/store/grpkas9pz7lg5j96dv4pmg7pbi7awh5f-saga-6.3.0
/nix/store/fsh22zz5qibmzrzr3pix8yz3hw8d45n9-saga-2.3.2
/nix/store/nl4ahingyykjm5fhzcxqfx8521nv90rd-vigra-1.11.1
```
