From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspcud: fix by updating the dependencies
Date: Wed, 09 Nov 2016 19:43:35 +0000
Message-ID: <20086.c259506833@nixpkgs.nixlore.dev>
In-Reply-To: <20086@nixpkgs.nixlore.dev>
References: <20086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20086#issuecomment-259506833
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anybody tested running `opam` after the update of `aspcud`?

`aspcud` doesn't seem to work for me:

```
[WARNING] External solver failed with inconsistent return value. Request saved to
          "/home/lukas/.opam/log/solver-error-24753-1.cudf"
[ERROR] External solver failure, please fix your installation and check /home/lukas/.opam/config
        and variable $OPAMEXTERNALSOLVER.
        You may also retry with option --use-internal-solver
```

Has anybody got a working `opam`?

ping @Zimmi48
