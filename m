From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: overridable stdenv, and propagatedBuildInputs
Date: Wed, 01 May 2019 11:41:21 +0000
Message-ID: <58212.c488262916@nixpkgs.nixlore.dev>
In-Reply-To: <58212@nixpkgs.nixlore.dev>
References: <58212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58212#issuecomment-488262916
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started rebasing this onto master and also fixing a few nitpicks that I have.

@P-E-Meunier do you have the exact list of packages that you added? Which of these (besides nettle) required the overrides? I am also working on adding a few tests for the override feature so we can verify that things work (now and in the future).
