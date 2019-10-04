From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Fri, 04 Oct 2019 15:19:32 +0000
Message-ID: <70150.c538442631@nixpkgs.nixlore.dev>
In-Reply-To: <70150@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#issuecomment-538442631
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want PRs like this that change `configuration-nix.nix` to be based on the `haskell-updates` branch? I was thinking it wouldn't be necessary, because it won't affect the `hackage2nix` process.

Yes, I agree. It seems unnecessary to have those kind of PRs go through `haskell-updates`.
