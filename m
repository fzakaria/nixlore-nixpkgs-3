From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.37.4 -> 0.39.0
Date: Sun, 12 Feb 2017 12:06:59 +0000
Message-ID: <22700.c279214065@nixpkgs.nixlore.dev>
In-Reply-To: <22700@nixpkgs.nixlore.dev>
References: <22700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22700#issuecomment-279214065
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing a particular version of a dependency is usually done at the call site (with `callPackage … { … inherit (ocamlPackages_4_02) ocaml; }`).
