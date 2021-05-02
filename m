From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Sun, 02 May 2021 11:18:45 +0000
Message-ID: <72964.c830793154@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-830793154
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I'm not sure if I'm misunderstanding you, but this is what can be done by setting `skipLint = true;` in a VM test. As discussed in the PR where I added this, this should not be commited into nixpkgs (I started using it by default for my private VM tests though :P), but it helps at least pretty much for faster development.

@blaggacao I'm confused. First up, I asked for how to improve the semantics of an **existing** thing, so a purely cosmetic change, nothing too controversial about that, right? Also, let me put it like this, is there anything wrong with the suggestion to patch this away @jtojnar  brought up?
