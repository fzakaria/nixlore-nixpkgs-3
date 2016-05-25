From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten
Date: Wed, 25 May 2016 01:54:26 +0000
Message-ID: <15636.c221453043@nixpkgs.nixlore.dev>
In-Reply-To: <15636@nixpkgs.nixlore.dev>
References: <15636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15636#issuecomment-221453043
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight Awesome! Do you think we should set EMCONFIGURE=2 by default in Nix? I think emscripten is just having trouble finding whatever binutils it needs.

A while back I was looking into making a "crossSystem" for JavaScript - that is an stdenv based for JavaScript that would shim in the relevant emscripten stuff. It's difficult to do though because cross compilation is kind of broken right now.
