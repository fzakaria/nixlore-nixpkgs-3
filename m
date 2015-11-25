From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 25 Nov 2015 19:32:16 +0000
Message-ID: <7701.c159708724@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159708724
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Sorry, forgot about that. I've added a NixOS jobset: http://hydra.nixos.org/jobset/nixos/closure-size. 

@lethalman Not sure if we should continue that convention, since negated options (`dontFoo`) are generally considered less readable than the alternative (`doFoo`).
