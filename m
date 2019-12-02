From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.irmin: init at 1.4.0
Date: Mon, 02 Dec 2019 06:56:47 +0000
Message-ID: <74818.c560259595@nixpkgs.nixlore.dev>
In-Reply-To: <74818@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818#issuecomment-560259595
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there! Are you packaging tezos? We did this work a while ago. Managed to produce some static binaries for it, too. Here's the set of overrides we used to get it to build

Yeah, kind of. I did something similar to that gist to get `dune build` to work at the root (using mainnet so far), and thought I might as well upstream the derivations. Yours seem slightly more up-to-date though, I haven't needed `ipaddr 4.0.0` for instance (though the dune file does state >= 4.0). Admittedly I haven't actually checked anything other than "does this actually produce a working binary" yet.

> Also, feel free to cherry-pick some of https://github.com/serokell/nixpkgs/commits/ocaml-cross-fixes

Oh thanks
