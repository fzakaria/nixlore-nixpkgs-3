From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: adds missing pkg-config file and headers
Date: Fri, 22 Jul 2016 14:46:21 +0000
Message-ID: <17173.c234563732@nixpkgs.nixlore.dev>
In-Reply-To: <17173@nixpkgs.nixlore.dev>
References: <17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17173#issuecomment-234563732
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I think the `${shortName}` variables are a bit over the top / unnecessary since it isn't likely to change (ie: it isn't a template we're going to apply to other projects.)

That said: it compiles for me and looks good.

---

Reviewed 2 of 2 files at r1.
Review status: all files reviewed at latest revision, all discussions resolved.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17173#-:-KNI3J8nDBeNQF1IxO1Z:504371796)_
