From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Tue, 05 Nov 2019 20:57:44 +0000
Message-ID: <71791.c550016657@nixpkgs.nixlore.dev>
In-Reply-To: <71791@nixpkgs.nixlore.dev>
References: <71791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71791#issuecomment-550016657
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk if it is just used by consumers of `release-lib.nix` and not `release-lib.nix` itself, then let's definitely get rid of it. I agree that the underlying issue of getting rid of this Linux assumption is worth fixing, and my change doesn't directly help with that, but at least the Linux assumptions are not obfuscated with tech debt with my change.
