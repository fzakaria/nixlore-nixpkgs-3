From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Mon, 11 Apr 2016 19:20:55 +0000
Message-ID: <10874.c208511090@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-208511090
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for the clarification--sounds good to me. Time to get designing then!

> I propose setting system to be the crossSystem-style attribute set for the targeted system, and combining `bootStdenv` and `crossSystem` into `bootSystem`, representing the host system on which the builders are run.

Hmm, I thought `crossSystem` _was_ the targeted system, and the problem is we don't have a similarly-detailed way to talk about the host system.
