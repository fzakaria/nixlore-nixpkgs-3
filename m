From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update findlib to latest version.
Date: Tue, 23 Sep 2014 21:47:00 +0000
Message-ID: <4224.c56595271@nixpkgs.nixlore.dev>
In-Reply-To: <4224@nixpkgs.nixlore.dev>
References: <4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4224#issuecomment-56595271
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm reading this wrong but it seems from https://travis-ci.org/NixOS/nixpkgs/builds/36025301 that this fails to build with `… -classic-display -no-links bytes.cmi bytes.cmalfind install bytes ../META bytes.cmi bytes.cma -optional bytes.cmx bytes.a bytes.cmxa bytes.cmxs/bin/sh: 1: ocamlfind: not found`
