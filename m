From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt48: match whitespace in context of patch to better apply on @dtzWill's tree and maybe future nixpkgs too
Date: Wed, 29 Nov 2017 15:18:26 +0000
Message-ID: <32173.c347892051@nixpkgs.nixlore.dev>
In-Reply-To: <32173@nixpkgs.nixlore.dev>
References: <32173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32173#issuecomment-347892051
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked this change onto my tree which definitely configures Qt a bit differently; it's likely the generated Makefile before patching is slightly different which is why it works on Hydra and such but not for me.

(EDIT: I put a snippet from logs but that didn't preserve the tabs so it's useless :innocent:)

I readily believe/accept this is not a problem in current nixpkgs.  But fixing it might make things work better in the future if we configure Qt differently or something.

Anyway shouldn't break anything to fix-- but would trigger a mass rebuild if I'm not mistaken.  So maybe should be put into staging instead?
