From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, firefox-bin: 51.0.1 -> 52.0, firefox-esr: 45.7esr -> 52.0esr
Date: Wed, 08 Mar 2017 11:18:21 +0000
Message-ID: <23599.c285015244@nixpkgs.nixlore.dev>
In-Reply-To: <23599@nixpkgs.nixlore.dev>
References: <23599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23599#issuecomment-285015244
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch seem to break firefox: http://hydra.nixos.org/build/49823989

```
DEBUG: configure:10605: checking for nss-config
DEBUG: configure:10640: checking for NSS - version >= 3.28.3
DEBUG: configure: error: you don't have NSS installed or your version is too old
ERROR: old-configure failed
builder for ‘/nix/store/93cs7h14ga6shabzf7g6kj83zkjxmshm-firefox-unwrapped-52.0.drv’ failed with exit code 1
```
