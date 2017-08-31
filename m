From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrnl: support journal encryption by default
Date: Thu, 31 Aug 2017 20:10:19 +0000
Message-ID: <28750.rc136436560@nixpkgs.nixlore.dev>
In-Reply-To: <28750.patch.bb8c81d0553c@nixpkgs.nixlore.dev>
References: <28750@nixpkgs.nixlore.dev> <28750.patch.bb8c81d0553c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28750#discussion_r136436560
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11603,6 +11603,7 @@ in {
>    jrnl = buildPythonPackage rec {

can you also move this package from  `python-packages.nix` to a dedicated file and add a reference to `all-packages.nix`. It is not a library and therefor does not belong here.
