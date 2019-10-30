From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB WWAN network-manager connection fails to start
Date: Wed, 30 Oct 2019 23:29:37 +0000
Message-ID: <72330.c548154920@nixpkgs.nixlore.dev>
In-Reply-To: <72330@nixpkgs.nixlore.dev>
References: <72330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72330#issuecomment-548154920
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is interesting, we give an absolute path for `pppd` with `-Dpppd=${ppp}/bin/pppd` in meson.
Perhaps this suggests that had no effect.
