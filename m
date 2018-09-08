From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Sat, 08 Sep 2018 03:14:20 +0000
Message-ID: <45635.c419608516@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-419608516
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How this works on macos? The driver is provided by OS but apps are supposed/OK to use source-built mesa's libGL?

Yeah that looks like it. Mostly stuff like ```libGL``` and stuff are needed to compile a few dependencies.
