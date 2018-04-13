From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fbsetbg from fluxbox creates a malformed .fehbg in nixos-18.03
Date: Fri, 13 Apr 2018 00:14:24 +0000
Message-ID: <38882.c380982023@nixpkgs.nixlore.dev>
In-Reply-To: <38882@nixpkgs.nixlore.dev>
References: <38882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38882#issuecomment-380982023
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also add that simply using an older fluxbox path I had on the nix store (from 17.09) produced the same result.

This leads me to believe the issue lies elsewhere but is now triggered by `fbsetbg`.
