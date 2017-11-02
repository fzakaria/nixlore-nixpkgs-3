From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is pretty old
Date: Thu, 02 Nov 2017 17:47:41 +0000
Message-ID: <31092.c341504166@nixpkgs.nixlore.dev>
In-Reply-To: <31092@nixpkgs.nixlore.dev>
References: <31092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31092#issuecomment-341504166
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@castilma 
```
mkdir -p ~/.config/nixpkgs/overlays/
curl -L https://raw.githubusercontent.com/mozilla/nixpkgs-mozilla/master/firefox-overlay.nix > ~/.config/nixpkgs/overlays/firefox-overlay.nix
nix-env -iA nixos.latest.firefox-nightly-bin
```
