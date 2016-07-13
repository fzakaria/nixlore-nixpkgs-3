From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awscli: backport 1.10.1 -> 1.10.46 to 16.03
Date: Wed, 13 Jul 2016 20:48:17 +0000
Message-ID: <16924.c232481852@nixpkgs.nixlore.dev>
In-Reply-To: <16924@nixpkgs.nixlore.dev>
References: <16924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16924#issuecomment-232481852
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I was able to build those packages with

```
nix-shell -p pythonPackages.aws_shell python35Packages.boto3 -I nixpkgs=. --pure
```

on 19a4935c5513575b8f1368f897f8721cbf2ddb4f.
