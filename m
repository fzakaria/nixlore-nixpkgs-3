From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql parallel builds fail on Darwin
Date: Wed, 28 Nov 2018 00:38:13 +0000
Message-ID: <51093.c442273643@nixpkgs.nixlore.dev>
In-Reply-To: <51093@nixpkgs.nixlore.dev>
References: <51093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51093#issuecomment-442273643
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with your reading @delroth that it appears to happen within the `ar rcs`, but all I can say is that it was repeatedly failing to build, then passed with `nix-build --cores 1 --max-jobs 1`.
