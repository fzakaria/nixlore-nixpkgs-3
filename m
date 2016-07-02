From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guake broken
Date: Sat, 02 Jul 2016 21:02:17 +0000
Message-ID: <15978.c230121890@nixpkgs.nixlore.dev>
In-Reply-To: <15978@nixpkgs.nixlore.dev>
References: <15978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15978#issuecomment-230121890
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the similar D-Bus error for another package. I'm able to workaround it by installing `gconf` with `nix-env` along with instructions from https://nixos.org/wiki/Solve_GConf_errors_when_running_GNOME_applications.

Could you please test if that works for you?
