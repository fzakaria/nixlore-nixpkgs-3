From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Sat, 15 Sep 2018 16:01:07 +0000
Message-ID: <45960.c421591440@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-421591440
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval of `hydra` package currently fails on 18.09 @ f829dbfaaa5 (https://hydra.nixos.org/eval/1478932)
```
$ nix-build . -A hydra
error: attribute 'stm_2_4_5_0' missing, at ...
```

@domenkozar could that be related to the haskell updates you mentioned?
