From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Sun, 06 Oct 2019 09:28:47 +0000
Message-ID: <70238.c538727650@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-538727650
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also fought with this a bit recently, here's a very hacky way of enabling an `x86_64-unknown-linux-musl` target: https://github.com/NixOS/nixpkgs/compare/NixOS:0002a7d...nmattia:5d31288

I'll try to clean it up and shoehorn it in the current cross compilation framework. I just could not get it to work by not using the bundled LLVM, and @TheSandwichMakr I see you have something similar here.
