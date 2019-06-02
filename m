From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.29 -> 1.30
Date: Sun, 02 Jun 2019 20:22:17 +0000
Message-ID: <62429.c498062339@nixpkgs.nixlore.dev>
In-Reply-To: <62429@nixpkgs.nixlore.dev>
References: <62429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62429#issuecomment-498062339
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It certainly still seems alive upstream, so I expect a bit of delay might save us some work: https://gitlab.gnome.org/GNOME/gtk-doc/commit/12d9a698fb – though perhaps we do know fixes for (almost) everything already; I didn't look too carefully before doing the reverts. If you want to try it now, I'd probably create a _separate_ single-platform jobset on Hydra just for this.

Sounds good, do know that I did actually investigate rather carefully even though I was rather busy with my residency in Barcalona... (trying to be prompt after the change was merged was difficult).
I don't have any access to the hydra infrastructure currently so someone would have to configure that for me on my behalf or grant that.
