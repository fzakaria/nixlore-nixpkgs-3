From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.{or,and} -> lib.{bor,band}
Date: Wed, 03 May 2017 07:54:16 +0000
Message-ID: <25475.c298844861@nixpkgs.nixlore.dev>
In-Reply-To: <25475@nixpkgs.nixlore.dev>
References: <25475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25475#issuecomment-298844861
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to parse all the nix files in nixpkgs with a modified nix whose parses do not accept `or` as a variable name, and − apart for a couple of unrelated failures −, everything parsed fine, so I assume all uses of `or` as a variable or attribute name have been removed.
