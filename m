From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system throws internal error for `attrsOf` edge-case
Date: Tue, 29 Sep 2020 08:20:52 +0000
Message-ID: <82407.c700533189@nixpkgs.nixlore.dev>
In-Reply-To: <82407@nixpkgs.nixlore.dev>
References: <82407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82407#issuecomment-700533189
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been resolved in 20.09. `config.foo` evaluates to the same, correct error in both cases.
```
config = { foo = «error: The option value `foo' in `<unknown-file>' is not of type `attribute set of booleans'.»; };
```
