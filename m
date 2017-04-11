From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gtk3 to clutter buildInputs
Date: Tue, 11 Apr 2017 22:40:23 +0000
Message-ID: <24815.c293421109@nixpkgs.nixlore.dev>
In-Reply-To: <24815@nixpkgs.nixlore.dev>
References: <24815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24815#issuecomment-293421109
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra The first pass of this was just a copy of the previous PR that mentioned fixing `gnome3.sushi`; I saw that the package was broken and thought I'd apply the same change.

I've moved the `gtk3` to `buildInputs`, and `sushi` still works. Does this address your comment? Thanks for the help here; I'm still relatively new to nix, so the feedback is appreciated.
