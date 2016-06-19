From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termite sets unknown TERM variable
Date: Sun, 19 Jun 2016 21:31:04 +0000
Message-ID: <8473.c227021482@nixpkgs.nixlore.dev>
In-Reply-To: <8473@nixpkgs.nixlore.dev>
References: <8473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8473#issuecomment-227021482
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how this part of nix works, but why can't the user installed terminfo get linked into ~/nix-profile/share/terminfo? It seems it works for ~/nix-profile/share/applications for example.

edit: ok, using systemPackages worked, thanks
