From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusk: init at v0.23.0
Date: Sat, 31 Aug 2019 22:37:07 +0000
Message-ID: <66710.c526870143@nixpkgs.nixlore.dev>
In-Reply-To: <66710@nixpkgs.nixlore.dev>
References: <66710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66710#issuecomment-526870143
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you happen to know how to add app name / icon to the lauancher? Fully functional but requires typing "tusk" at cmd line vs using eg KDE launcher

[This](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/ssb/patchwork/default.nix) looks like a reasonable example to work from.
