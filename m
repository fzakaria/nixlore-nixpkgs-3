From: "kojiromike" <kojiromike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell uses hobbled bash in user PATH
Date: Tue, 06 Jun 2017 22:17:39 +0000
Message-ID: <26427.c306633473@nixpkgs.nixlore.dev>
In-Reply-To: <26427@nixpkgs.nixlore.dev>
References: <26427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26427#issuecomment-306633473
X-GitHub-Login: kojiromike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, my real default.nix is basically the one described in the
contributors guide as how to mimic virtualenv.
On Tue, Jun 6, 2017 at 15:30 Daniel Peebles <notifications@github.com>
wrote:

> I think this ties into the usual "there are two reasons people want to run
> nix-shell" spiel: some people want to debug Nix derivations (probably even
> with accurate sandbox emulation if desired), and others just want a better
> virtualenv to do arbitrary things with an arbitrary set of packages in
> scope, ideally with customizable shells, completions, and various other
> user-friendly niceties that make no sense inside a derivation. I think
> @edolstra <https://github.com/edolstra>'s work on a new Nix UI calls one nix
> shell and the other nix use but I haven't checked recently.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/26427#issuecomment-306592551>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABfmX_3jsleOjccbFD3kw_8Epz_7husPks5sBajLgaJpZM4Nxijc>
> .
>
