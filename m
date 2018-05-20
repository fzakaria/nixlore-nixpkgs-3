From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Sun, 20 May 2018 17:56:10 +0000
Message-ID: <40826.c390499555@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-390499555
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @vcunat @veprbl I've tested this and built it on NixOS and on a single-user enterprise linux installation with a non-standard nix-store path; both appear to be working.  I was initially trying to just go straight to `texlive-2018` with a full pkgs upgrade, but ran into a bunch of problems and figured I'd get `texlive-2017` building from source again to shore up my knowledge on this process.

I can understand not wanting to upgrade it and instead just going straight to `texlive-2018`; now that I have 2017 working I may give 2018 another shot, but without a stable mirror I'd need some help/coordination on pinning the source packages from CTAN.
