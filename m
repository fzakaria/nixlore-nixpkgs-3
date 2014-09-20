From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 12:34:22 +0000
Message-ID: <4133.c56266668@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56266668
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you pass a set of overrides as an argument to `mkOcamlPackages` that adapts the contents of the package set? Then all configuration know-how would be centralized in one place.
