From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: myEnvFun is broken
Date: Tue, 25 Nov 2014 14:46:47 +0000
Message-ID: <5111.c64409494@nixpkgs.nixlore.dev>
In-Reply-To: <5111@nixpkgs.nixlore.dev>
References: <5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5111#issuecomment-64409494
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if related, but I just noticed, that myEnvFun prints the following error on load.

```
$ load-env-myenv
/nix/store/q97va58l565nhccqwbprf84hx05zbrvp-env-myenv/dev-envs/myenv: line 41: rm: command not found
```

`stdenv` is part of the `buildInputs` of that environment.
