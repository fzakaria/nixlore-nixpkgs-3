From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: don't remove luatex from packages that require it.
Date: Mon, 19 Feb 2018 09:13:06 +0000
Message-ID: <33698.c366628786@nixpkgs.nixlore.dev>
In-Reply-To: <33698@nixpkgs.nixlore.dev>
References: <33698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33698#issuecomment-366628786
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I'm sorry.  I haven't been really following texlive tickets lately.  I'm spread over much nix* stuff and TeX happens to be relatively low on my priority list.  It had been different when I created this framework, as I was using LaTeX a lot, I had more time for nix*, our texlive was composed of large packages being fully rebuilt on every stdenv change, etc.  I think it would be better if there was someone else willing to take over the maintainership.

Closure size was certainly the motivation for this removal.  Maybe the situation has changed since 2015, I don't know.  Anyway, at a superficial look this seems OK, so feel free to merge (you probably know better than me from the brief look).
