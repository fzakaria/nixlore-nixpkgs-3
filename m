From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install google-fonts: hash mismatch
Date: Mon, 19 Dec 2016 16:28:27 +0000
Message-ID: <20282.c268009132@nixpkgs.nixlore.dev>
In-Reply-To: <20282@nixpkgs.nixlore.dev>
References: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282#issuecomment-268009132
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat How do I check whether my nix channel contains that commit? My nixpkgs version is 16.09.1086.7596205.

(I found this by running the command `nix-instantiate --eval -E '(import <nixpkgs> {}).lib.nixpkgsVersion'`.)
