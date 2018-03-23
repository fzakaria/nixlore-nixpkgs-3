From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 00:23:13 +0000
Message-ID: <37672.c375500021@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375500021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=121f5123-5b94-4913-9e86-0143b414cd78)

Attempted: git

Partial log (click to expand)
```
cannot build derivation '/nix/store/8wd04wbr36ajbi859fr9fiqycpil2xbl-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/prkjnj2dj22y4mz3mq835j7ikz1p5mfm-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/j70qhjqyyhkmmknp0gndvj6rrgvh4b42-asciidoc-8.6.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bvahyr7dwzz9a4jhic2yaqs1ylpkwyxa-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yz2875g0mqm4crk9wzzi7vv0ixcg85k4-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2rgmxssdn220x97qkcm33fp3mv3n6f94-xmlto-0.0.28.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/780whkmmp9j2m8xlphb4mjzlndvd8n3c-opensp-1.5.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8hff3375q4kn1075nml0x097hfsmg2k8-docbook2X-0.8.8.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/zjfafma32jwcy38pdhv3wwbkdys3qlwm-git-2.16.3.drv': 33 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/zjfafma32jwcy38pdhv3wwbkdys3qlwm-git-2.16.3.drv' failed
```
