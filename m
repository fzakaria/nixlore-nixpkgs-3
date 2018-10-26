From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: Unbreak on aarch64
Date: Fri, 26 Oct 2018 16:22:24 +0000
Message-ID: <49164.c433464489@nixpkgs.nixlore.dev>
In-Reply-To: <49164@nixpkgs.nixlore.dev>
References: <49164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49164#issuecomment-433464489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49164&attempt_id=93250828-bec8-4018-a5ab-cb85ac6c4a62)

Attempted: mono

Partial log (click to expand)
```
these paths will be fetched (114.02 MiB download, 434.46 MiB unpacked):
  /nix/store/hska1hhbxhpxvwpyas4g9yjj8019s864-libgdiplus-2.10.9
  /nix/store/sx8h2w1hfgbs542fhr3a3pmk1yrzb1kx-mono-5.8.0.108
copying path '/nix/store/hska1hhbxhpxvwpyas4g9yjj8019s864-libgdiplus-2.10.9' from 'https://cache.nixos.org'...
copying path '/nix/store/sx8h2w1hfgbs542fhr3a3pmk1yrzb1kx-mono-5.8.0.108' from 'https://cache.nixos.org'...
/nix/store/sx8h2w1hfgbs542fhr3a3pmk1yrzb1kx-mono-5.8.0.108
```
