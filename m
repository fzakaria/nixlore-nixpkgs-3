From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Wed, 10 Oct 2018 02:21:37 +0000
Message-ID: <48116.c428415532@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-428415532
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I hadn't understood that, thanks! In that case I agree that this is the right thing to do.

I do think there's probably an issue with themes installed with nix-env (what happens if you have icons for the same theme spread across multiple XDG_DATA_DIRS anyway?), but arguably upstream should provide a better utility for that.
