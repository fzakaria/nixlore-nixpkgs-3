From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.29 -> 1.30
Date: Sun, 02 Jun 2019 07:16:05 +0000
Message-ID: <62429.c498006094@nixpkgs.nixlore.dev>
In-Reply-To: <62429@nixpkgs.nixlore.dev>
References: <62429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62429#issuecomment-498006094
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It certainly still seems alive upstream, so I expect a bit of delay might save us some work: https://gitlab.gnome.org/GNOME/gtk-doc/commit/12d9a698fb &ndash; though perhaps we do know fixes for (almost) everything already; I didn't look too carefully before doing the reverts.  If you want to try it now, I'd probably create a *separate* single-platform jobset on Hydra just for this.
