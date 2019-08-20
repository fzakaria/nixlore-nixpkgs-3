From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: 1.3.1 -> 2.0.1
Date: Tue, 20 Aug 2019 17:12:03 +0000
Message-ID: <67096.rc315805723@nixpkgs.nixlore.dev>
In-Reply-To: <67096.patch.45d36237ba70@nixpkgs.nixlore.dev>
References: <67096@nixpkgs.nixlore.dev> <67096.patch.45d36237ba70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67096#discussion_r315805723
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
> @@ -2,31 +2,13 @@
>  
>  buildPythonPackage (rec {

```suggestion
buildPythonPackage rec {
```

the one at the end of the file as well
