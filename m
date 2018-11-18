From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtwebkit: fix build on Darwin
Date: Sun, 18 Nov 2018 10:37:15 +0000
Message-ID: <50521.c439682783@nixpkgs.nixlore.dev>
In-Reply-To: <50521@nixpkgs.nixlore.dev>
References: <50521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50521#issuecomment-439682783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50521&attempt_id=4ffc35f0-2684-458c-89d5-8d9bd4a96d17)

Attempted: qt59.qtwebkit

Partial log (click to expand)
```
copying path '/nix/store/p4b0avnpcvvj6b108zba9j61fgir5b2k-gtk+3-3.22.30' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/d13x5j7cmwj3y4jwwf2s3s40g45c954m-qtbase-5.9.3-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/iv2ibwcpxn5f1m11cyxdmcr6xwgmskl1-qtsvg-5.9.3-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/sdxi99k063l1dvqynbvxb27d4wmgrv4a-qtxmlpatterns-5.9.3' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/si9wniy5av8ra8d6ilpfandffp722ldx-qtdeclarative-5.9.3-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/3yz1yc9jkym7kpfjxc524c04p6hffjv5-qtmultimedia-5.9.3-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/b2shangmjpz6jg1jbxq300q0mcpcnb12-qtsensors-5.9.3-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/ykvcj41214nyad2c61rxs7hykwiq9pwm-qtlocation-5.9.3-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/d1zl28xwlllm24cij4vnv2d30ngby56g-qtwebkit-5.9.1' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/d1zl28xwlllm24cij4vnv2d30ngby56g-qtwebkit-5.9.1
```
