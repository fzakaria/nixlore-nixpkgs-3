From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtwebkit: fix build on Darwin
Date: Sat, 17 Nov 2018 20:57:42 +0000
Message-ID: <50521.c439647068@nixpkgs.nixlore.dev>
In-Reply-To: <50521@nixpkgs.nixlore.dev>
References: <50521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50521#issuecomment-439647068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50521&attempt_id=59b36811-3d9e-474d-a688-8c6e6178823f)

Attempted: qt5.qtwebkit

Partial log (click to expand)
```
copying path '/nix/store/w1g1g9qsbwnd9mv768gq0iahkah7x8x1-qtwebchannel-5.11.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/a83ibd3f6mdm744gq4r1pzgf1c2nw8cz-qtsvg-5.11.1-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/vf5cr6wgms6vzzjfwxg8b6w023jvf2di-qtxmlpatterns-5.11.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/72jbpg8xpqiy7vaj90q05v58g095hwd8-qtdeclarative-5.11.1-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/yi7m0sh0zsjj3xlncii0ik8h94fmn6ch-qtmultimedia-5.11.1-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/yf378rlvrkg889ypyl74xajqrdpvccwy-qtsensors-5.11.1-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/gnjs2iylshg30cdg53r7igvvmb9b470r-qtlocation-5.11.1-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/r8s2f07z14ynga40kk178bqg287gw3hz-qtwebchannel-5.11.1-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/14jr9wm6ch53q9sy3rabvdy5w6889b78-qtwebkit-5.212-alpha-01-26-2018' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/14jr9wm6ch53q9sy3rabvdy5w6889b78-qtwebkit-5.212-alpha-01-26-2018
```
