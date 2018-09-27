From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: fix `config.allowAliases = false` evaluation
Date: Thu, 27 Sep 2018 16:19:26 +0000
Message-ID: <47427.c425154719@nixpkgs.nixlore.dev>
In-Reply-To: <47427@nixpkgs.nixlore.dev>
References: <47427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47427#issuecomment-425154719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47427&attempt_id=6869b306-c547-44d3-aca7-55f7b9e84a69)

Attempted: arc-theme

Partial log (click to expand)
```
these paths will be fetched (2.54 MiB download, 9.87 MiB unpacked):
  /nix/store/5485lcpgc18si0hgrhq5wq3z4hgzbj6n-arc-theme-20180715
  /nix/store/9lg55g0pq9zsnk9gm7306dh6inqpzblk-gnome-themes-extra-3.28
  /nix/store/l7m0l22byv5hc3hi42wsvlgy8kwl0p13-gtk-engine-murrine-0.98.2
copying path '/nix/store/9lg55g0pq9zsnk9gm7306dh6inqpzblk-gnome-themes-extra-3.28' from 'https://cache.nixos.org'...
copying path '/nix/store/l7m0l22byv5hc3hi42wsvlgy8kwl0p13-gtk-engine-murrine-0.98.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5485lcpgc18si0hgrhq5wq3z4hgzbj6n-arc-theme-20180715' from 'https://cache.nixos.org'...
/nix/store/5485lcpgc18si0hgrhq5wq3z4hgzbj6n-arc-theme-20180715
```
