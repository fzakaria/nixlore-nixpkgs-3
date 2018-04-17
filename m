From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Tue, 17 Apr 2018 02:22:39 +0000
Message-ID: <38653.c381809734@nixpkgs.nixlore.dev>
In-Reply-To: <38653@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#issuecomment-381809734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38653&attempt_id=6cb236d5-eed0-4fbc-9e78-f677c7fe70e6)

Attempted: python2.pkgs.envs, python3.pkgs.envs

Partial log (click to expand)
```
  /nix/store/qnl49gcfcm25s0hyg2rc7hklr3q47qqa-xz-5.2.3
  /nix/store/w17llrglg9xnh5jdacg8y1avhpiq8n1i-python3.6-setuptools-39.0.1
copying path '/nix/store/4d57d7z2y38k62ibb20iha8d99bqbibw-python2.7-setuptools-39.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qnl49gcfcm25s0hyg2rc7hklr3q47qqa-xz-5.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/2siqm13s12084kpjzgx5m9z6rgjnbi07-python2.7-envs-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/w17llrglg9xnh5jdacg8y1avhpiq8n1i-python3.6-setuptools-39.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lxqzh17p3fyykp81mccagiaqh2xx0kz8-python3.6-envs-1.2.4' from 'https://cache.nixos.org'...
/nix/store/2siqm13s12084kpjzgx5m9z6rgjnbi07-python2.7-envs-1.2.4
/nix/store/lxqzh17p3fyykp81mccagiaqh2xx0kz8-python3.6-envs-1.2.4
```
