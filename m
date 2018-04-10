From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we tune "ghc -j" by passing appropriate +RTS flags?
Date: Tue, 10 Apr 2018 11:13:27 +0000
Message-ID: <35205.c380062408@nixpkgs.nixlore.dev>
In-Reply-To: <35205@nixpkgs.nixlore.dev>
References: <35205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35205#issuecomment-380062408
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This prescription is derived from intuition, not measurement.

IMHO, this is exactly the kind of prescription that should be derived from *measurement*, not intuition. I don't really want to hard-code any magic constants into our generic builder unless there's non-trivial evidence that these settings improve the performance in *all* realistic setups, i.e. for hydra.nixos.org as well as for other people who are running builds on their private machines.
