From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-derivation: fix position in trace
Date: Fri, 01 Feb 2019 11:15:25 +0000
Message-ID: <54801.c459689824@nixpkgs.nixlore.dev>
In-Reply-To: <54801@nixpkgs.nixlore.dev>
References: <54801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54801#issuecomment-459689824
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation.

~~~
nix-build -A coqPackages_8_9 
error: attribute '8.9' missing, at …/nixpkgs/pkgs/development/coq-modules/contribs/default.nix:24:57
~~~
