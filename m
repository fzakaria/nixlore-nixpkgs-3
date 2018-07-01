From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 22:37:28 +0000
Message-ID: <42748.c401638165@nixpkgs.nixlore.dev>
In-Reply-To: <42748@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#issuecomment-401638165
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm right, I'm fine with deprecating the options, but you should add a `mkRemovedOptionModule` for each removed option, so users of them aren't completely lost.
