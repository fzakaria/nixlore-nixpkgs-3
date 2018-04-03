From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 08:52:46 +0000
Message-ID: <38368.c378177298@nixpkgs.nixlore.dev>
In-Reply-To: <38368@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#issuecomment-378177298
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu I can mention the debug module in the manual (similar to [how generators is mentioned](https://nixos.org/nixpkgs/manual/#sec-generators)), but would rather not duplicate the docstrings (because that *will* go out of sync sooner rather than later).

If there’s a debugging tutorial, it should most likely go into a new chapter of the [nix pills](https://github.com/NixOS/nix-pills/tree/master/pills), which have been designated as our official tutorial as far as I can see.
