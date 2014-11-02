From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode: Terminfo missing
Date: Sun, 02 Nov 2014 17:04:42 +0000
Message-ID: <4768.c61414220@nixpkgs.nixlore.dev>
In-Reply-To: <4768@nixpkgs.nixlore.dev>
References: <4768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4768#issuecomment-61414220
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ertes urxvt already provides a separate output for its terminfo files, indeed for use on servers.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/rxvt_unicode/default.nix

just install `rxvt_unicode.terminfo` if you don't need urxvt itself.
