From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Fix dependencies on Darwin
Date: Thu, 23 Aug 2018 09:15:45 +0000
Message-ID: <45495.c415348854@nixpkgs.nixlore.dev>
In-Reply-To: <45495@nixpkgs.nixlore.dev>
References: <45495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45495#issuecomment-415348854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45495&attempt_id=f5c21732-5182-41ad-b5a6-ddee2773ea21)

Attempted: pass

Partial log (click to expand)
```
copying path '/nix/store/ppkgd6f742l17ax694vsnbvqmyv6zjxj-cairo-1.15.12' from 'https://cache.nixos.org'...
copying path '/nix/store/kvznziygw2fi17whyb297gngd7aqf22h-xclip-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/6i2ll7cvqh75ha90yn1rp0lm17yhalvz-xdotool-3.20160805.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kzsrw07a4x3sivm80msgd30g8xp4wwqr-cups-2.2.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/l8ivddgqzgylvrivgaja58nk2fjmbn97-pango-1.42.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1a98rf1lffkkjphld7p6bs1nf1c6fy28-gtk+-2.24.32' from 'https://cache.nixos.org'...
copying path '/nix/store/70wlg23bvyl8vy1gghmdnirk428b2fa7-pinentry-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qzl9r3zrj45wi8wwn1c9y03yd7mangxs-gnupg-2.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/f04yx04cqf9c4a180javih9cfhvlaz0m-password-store-1.7.3' from 'https://cache.nixos.org'...
/nix/store/f04yx04cqf9c4a180javih9cfhvlaz0m-password-store-1.7.3
```
