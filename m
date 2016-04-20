From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider striping and omitting DWARF in Go packages
Date: Wed, 20 Apr 2016 05:16:49 +0000
Message-ID: <14791.c212261805@nixpkgs.nixlore.dev>
In-Reply-To: <14791@nixpkgs.nixlore.dev>
References: <14791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14791#issuecomment-212261805
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The normal strip utility is already run in `fixupPhase`, so they're partially stripped already (although maybe not: https://github.com/NixOS/nixpkgs/pull/14824), but perhaps the Go tools can strip it more. It would be nice to have numbers on some Go packages in Nix.
