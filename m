From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbiyosys: add smt solver backends as optional deps
Date: Sat, 19 Oct 2019 21:56:58 +0000
Message-ID: <71402.c544200499@nixpkgs.nixlore.dev>
In-Reply-To: <71402@nixpkgs.nixlore.dev>
References: <71402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71402#issuecomment-544200499
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I mostly just don't see too much of a difference between `nativeBuildInputs = [ (symbiyosys.override { withBoolector = true; }) ];` and `nativeBuildInputs = [ symbiyosys boolector ];`, but I'm fine deferring to your or anyone else's opinions on this; I don't have a commit bit anyway ^^;
