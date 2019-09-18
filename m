From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: init at 0.1.5
Date: Wed, 18 Sep 2019 11:30:20 +0000
Message-ID: <69020.r289848910@nixpkgs.nixlore.dev>
In-Reply-To: <69020@nixpkgs.nixlore.dev>
References: <69020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69020#pullrequestreview-289848910
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

very cool that you can arbitrarily set the version (unlike me fetching tags https://github.com/teto/home/blob/master/config/nixpkgs/overlays/pkgs/gnvim/default.nix). 
The wrapper should be in another file so that one can override the unwrapped version.
