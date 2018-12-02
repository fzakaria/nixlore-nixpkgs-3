From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: disable subsecond mtime on darwin
Date: Sun, 02 Dec 2018 21:57:28 +0000
Message-ID: <51408.c443545996@nixpkgs.nixlore.dev>
In-Reply-To: <51408@nixpkgs.nixlore.dev>
References: <51408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51408#issuecomment-443545996
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a comment in the code? I can imagine someone discovering files _not_ being rebuilt in one of _their_ builds (the dual of our issue with `ranlib`), finding the `ac_cv_...` setting in the `.nix` file and being extremely confused.
