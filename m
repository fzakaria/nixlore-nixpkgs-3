From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obnam: removed
Date: Sat, 08 Sep 2018 12:06:59 +0000
Message-ID: <44422.c419637325@nixpkgs.nixlore.dev>
In-Reply-To: <44422@nixpkgs.nixlore.dev>
References: <44422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44422#issuecomment-419637325
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating my NixOS channel I have realised that it's time to find a new backup program. :-)

I think removing it from nixpkgs reflects the author's wishes because he asked for it to removed from the next release of Debian.

Lucky Nix users can run `nix run -f channel:nixos-18.03 obnam`, which should work for years to come.
