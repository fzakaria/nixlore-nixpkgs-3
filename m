From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_8_5: New expression
Date: Fri, 24 Apr 2015 16:54:26 +0000
Message-ID: <7539.c95991020@nixpkgs.nixlore.dev>
In-Reply-To: <7539@nixpkgs.nixlore.dev>
References: <7539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7539#issuecomment-95991020
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build this from the following environment in my `config.nix` file:

```
coq85Env = pkgs.myEnvFun {
  name = "coq85";
  buildInputs = [
    coq_8_5
    coqPackages_8_5.mathcomp
    coqPackages_8_5.ssreflect
  ];
};
```
