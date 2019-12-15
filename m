From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Sun, 15 Dec 2019 23:35:23 +0000
Message-ID: <75031.c565858974@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-565858974
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil what about this https://github.com/danbst/nixpkgs/commit/cd741598e7fea12de4a789bee88d29d5065fae64 ? This solves the containers options problems. I have just verified that generated manual includes only extra options.

BTW, I've just recalled that submodule types are mergeable. https://github.com/NixOS/nixpkgs/issues/24653#issuecomment-292684727 for insights. I wonder if `fullSubmodule` has same properties (specifically talking about those extra params for `fullSubmodule` args).
