From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl progress output gets mangled while running nixos-rebuild
Date: Mon, 07 May 2018 17:45:32 +0000
Message-ID: <40130.c387145810@nixpkgs.nixlore.dev>
In-Reply-To: <40130@nixpkgs.nixlore.dev>
References: <40130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40130#issuecomment-387145810
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a known issue. I think it occurs when you have Nix 1.x client and Nix 2.x daemon. It should be fixed when you have upgraded to 18.03.
