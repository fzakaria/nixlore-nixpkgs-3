From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add u2f support
Date: Mon, 25 Jun 2018 10:20:11 +0000
Message-ID: <42547.c399903890@nixpkgs.nixlore.dev>
In-Reply-To: <42547@nixpkgs.nixlore.dev>
References: <42547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42547#issuecomment-399903890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42547&attempt_id=e4cda3ee-a807-481b-9758-b94e8154e819)

Attempted: firefox-wrapper

Partial log (click to expand)
```
  /nix/store/jd9xcgbly8rcy3yzzy4mhmahv265grbf-librsvg-2.42.4
  /nix/store/vjq2h9ry2jc9rc064mabh2pfcr394k6h-firefox.desktop
  /nix/store/wh1r5i7w9c2ygw8kh4an1igzg13l534n-firefox-unwrapped-60.0.2
copying path '/nix/store/vjq2h9ry2jc9rc064mabh2pfcr394k6h-firefox.desktop' from 'https://cache.nixos.org'...
copying path '/nix/store/2bqrxp8j4ax2ka5car249bb8jdnh3rvm-adwaita-icon-theme-3.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2ryzkjf39xf3d9j6lxmgn859ai99lnwk-libcanberra-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/jd9xcgbly8rcy3yzzy4mhmahv265grbf-librsvg-2.42.4' from 'https://cache.nixos.org'...
copying path '/nix/store/wh1r5i7w9c2ygw8kh4an1igzg13l534n-firefox-unwrapped-60.0.2' from 'https://cache.nixos.org'...
building '/nix/store/pjhm66fslm6bb5vp0nxw6a9llbaa6l5g-firefox-60.0.2.drv'...
/nix/store/r80i3l998wv8vs0ifp7h6fi4ajqwzpf1-firefox-60.0.2
```
