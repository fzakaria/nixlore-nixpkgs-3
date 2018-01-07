From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Sun, 07 Jan 2018 18:24:12 +0000
Message-ID: <23601.c355841851@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-355841851
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobbypriambodo I would put this into [nix-profile.sh.in](https://github.com/NixOS/nix/blob/master/scripts/nix-profile.sh.in#L79). (not sure what nix-daemon.sh is used for)
