From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nix.package = pkgs.nixUnstable) running basic nix-shell or nix-repl commands causes user to be logged out
Date: Sun, 25 Feb 2018 13:48:17 +0000
Message-ID: <35485.c368310800@nixpkgs.nixlore.dev>
In-Reply-To: <35485@nixpkgs.nixlore.dev>
References: <35485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35485#issuecomment-368310800
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann you're right... I did do that as well! That's totally it then!

The weird thing is that I _thought_ I correctly removed that and did `nixos-rebuild switch` + reboot -- so I didn't think that that could be what was causing this. But it sounds like it totally is!
