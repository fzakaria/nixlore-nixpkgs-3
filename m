From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: create mono4 & mono5 aliases and fix gtk-sharp/pdfmod builds
Date: Wed, 02 May 2018 21:30:17 +0000
Message-ID: <39886.c386127703@nixpkgs.nixlore.dev>
In-Reply-To: <39886@nixpkgs.nixlore.dev>
References: <39886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39886#issuecomment-386127703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39886&attempt_id=30fdf728-cc78-4202-a8a8-379135d2b330)

Attempted: mono

Partial log (click to expand)
```
these paths will be fetched (114.03 MiB download, 434.49 MiB unpacked):
  /nix/store/2l2ybwzmp016j3jkpn0mrwskf7wbqxvx-mono-5.8.0.108
  /nix/store/n3lp4h85j8mpvpv4vcif7j276nd31y5s-libgdiplus-2.10.9
copying path '/nix/store/n3lp4h85j8mpvpv4vcif7j276nd31y5s-libgdiplus-2.10.9' from 'https://cache.nixos.org'...
copying path '/nix/store/2l2ybwzmp016j3jkpn0mrwskf7wbqxvx-mono-5.8.0.108' from 'https://cache.nixos.org'...
/nix/store/2l2ybwzmp016j3jkpn0mrwskf7wbqxvx-mono-5.8.0.108
```
