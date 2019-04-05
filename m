From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch libarchive locale handling
Date: Fri, 05 Apr 2019 04:29:06 +0000
Message-ID: <58993.c480144431@nixpkgs.nixlore.dev>
In-Reply-To: <58993@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993#issuecomment-480144431
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building mpv using `nix build '(with import <nixpkgs> {}; pkgs.mpv.override { archiveSupport = true; })'` gives me an `mpv` that fails with "Failed to recognize file format."

Looks good?
