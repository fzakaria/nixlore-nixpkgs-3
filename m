From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 3.2.4 -> 3.3.2 plus new dependencies.
Date: Mon, 21 Jan 2019 13:32:28 +0000
Message-ID: <54417.rc249450721@nixpkgs.nixlore.dev>
In-Reply-To: <54417.patch.a7a843314f79@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev> <54417.patch.a7a843314f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417#discussion_r249450721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -14,14 +14,17 @@ in
>  
>  python3Packages.buildPythonApplication rec {
>    name = "electrum-${version}";

```suggestion
  pname = "electrum";
```
