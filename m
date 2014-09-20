From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 20:17:32 +0000
Message-ID: <4133.c56279113@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56279113
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually not convinced either, but this has the advantage that it is approximately how HaskellPackages work.  I'd be interested to try out your proposal on HaskellPackages to see how it scales.  I'm worried that things start getting complex when you have chains of dependencies with your method.  The current method creates a curated list of acceptable packages for each ocaml release, which for better or worse, appears to be the state of the art for assembling distributions.
