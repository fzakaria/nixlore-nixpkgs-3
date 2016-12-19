From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install google-fonts: hash mismatch
Date: Mon, 19 Dec 2016 20:03:37 +0000
Message-ID: <20282.c268063769@nixpkgs.nixlore.dev>
In-Reply-To: <20282@nixpkgs.nixlore.dev>
References: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282#issuecomment-268063769
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case this might be useful, the output of `cat /nix/var/nix/profiles/per-user/root/channels/nixpkgs/.version` is 17.03, but the output of `cat /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/.version` is 16.09.
