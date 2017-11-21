From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Tue, 21 Nov 2017 21:11:55 +0000
Message-ID: <31889.c346162372@nixpkgs.nixlore.dev>
In-Reply-To: <31889@nixpkgs.nixlore.dev>
References: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889#issuecomment-346162372
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git clone, make the change, then `sudo nixos-rebuild switch -I nixpkgs=/path/to/local/nixpkgs`.
