From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions on hydra
Date: Fri, 20 Mar 2020 20:36:27 +0000
Message-ID: <82893.c601899734@nixpkgs.nixlore.dev>
In-Reply-To: <82893@nixpkgs.nixlore.dev>
References: <82893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82893#issuecomment-601899734
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar error appear continuously on Hydra &ndash; reference to some *other* package where the file suddenly appears missing or malformed.  I believe there's some problem in the builder set up.  Too aggressive GC (if that's even possible) or some other corruption.  The errors I've seen always disappeared on restarting the builds.

EDIT: but the `Security/Security.h` thing is probably something different than what I meant.
