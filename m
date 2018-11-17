From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtwebkit: fix build on Darwin
Date: Sat, 17 Nov 2018 23:32:50 +0000
Message-ID: <50521.c439655511@nixpkgs.nixlore.dev>
In-Reply-To: <50521@nixpkgs.nixlore.dev>
References: <50521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50521#issuecomment-439655511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50521&attempt_id=e3081d93-14ce-41a2-a1d8-732985fde469)

Attempted: qt59.qtwebkit

Partial log (click to expand)
```
copying path '/nix/store/2g26h6xmc25vk0fxwa18scjrlqrq7jvz-qtsvg-5.9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/sdxi99k063l1dvqynbvxb27d4wmgrv4a-qtxmlpatterns-5.9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/iv2ibwcpxn5f1m11cyxdmcr6xwgmskl1-qtsvg-5.9.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/si9wniy5av8ra8d6ilpfandffp722ldx-qtdeclarative-5.9.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3yz1yc9jkym7kpfjxc524c04p6hffjv5-qtmultimedia-5.9.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/b2shangmjpz6jg1jbxq300q0mcpcnb12-qtsensors-5.9.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ykvcj41214nyad2c61rxs7hykwiq9pwm-qtlocation-5.9.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/d1zl28xwlllm24cij4vnv2d30ngby56g-qtwebkit-5.9.1' from 'https://cache.nixos.org'...
cannot link '/nix/store/.links/0c7w99ryzk4s2ss6i8z3j54bhn4mpmqnaf1r50svzv5d7579xb6a' to '/nix/store/d1zl28xwlllm24cij4vnv2d30ngby56g-qtwebkit-5.9.1/lib/libQt5WebKit.prl': No space left on device
/nix/store/d1zl28xwlllm24cij4vnv2d30ngby56g-qtwebkit-5.9.1
```
