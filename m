From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-remote-hg: fix the derivation name
Date: Wed, 02 Mar 2016 21:45:16 +0000
Message-ID: <13623.c191446799@nixpkgs.nixlore.dev>
In-Reply-To: <13623@nixpkgs.nixlore.dev>
References: <13623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13623#issuecomment-191446799
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathan7  also `rev` could be used in `version`

but then maybe we should remove `git-remote-hg` in favor of [git-cinnabar](https://github.com/glandium/git-cinnabar), which i'm about to package (if nobody does it before me)
