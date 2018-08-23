From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Fix dependencies on Darwin
Date: Thu, 23 Aug 2018 09:15:25 +0000
Message-ID: <45495.c415348760@nixpkgs.nixlore.dev>
In-Reply-To: <45495@nixpkgs.nixlore.dev>
References: <45495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45495#issuecomment-415348760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45495&attempt_id=fc5db2d2-fd08-438c-a12d-a2406c8f13fc)

Attempted: pass

Partial log (click to expand)
```
  /nix/store/pj942j76qj97pir1k06wcvi0lbwphwyh-pass-extensions-env
  /nix/store/xi8ir8jl58h9fakzis8rawj91kl4w5bs-password-store-1.7.3
copying path '/nix/store/pj942j76qj97pir1k06wcvi0lbwphwyh-pass-extensions-env' from 'https://cache.nixos.org'...
copying path '/nix/store/39g9p6r533sscc7igywbi251fzrsn0ww-dmenu-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/f7vrf4a2zw5ddlmaca7hgj5liw5i38g6-qrencode-4.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lb3fqnskif90q2vpdfm17jxfn9n8qi3w-tree-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gmz9x8c9i680yfkh9fxqs81zp7rqd75c-xclip-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/nvsnza07891iri4d183r48vm95fjk7s8-xdotool-3.20160805.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xi8ir8jl58h9fakzis8rawj91kl4w5bs-password-store-1.7.3' from 'https://cache.nixos.org'...
/nix/store/xi8ir8jl58h9fakzis8rawj91kl4w5bs-password-store-1.7.3
```
