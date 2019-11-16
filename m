From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam adds support for Linux namespaces
Date: Sat, 16 Nov 2019 00:34:19 +0000
Message-ID: <73191.c554582472@nixpkgs.nixlore.dev>
In-Reply-To: <73191@nixpkgs.nixlore.dev>
References: <73191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73191#issuecomment-554582472
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is bouncing off of a `libva.so not found` error, `pkgs.steam.overrideAttrs (orig: { extraPkgs = with pkgs; [ libva ]; });` might work around it for you, as it did for me.
