From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykde4: init at 4.14.3
Date: Thu, 02 Nov 2017 18:24:14 +0000
Message-ID: <30985.rc148620903@nixpkgs.nixlore.dev>
In-Reply-To: <30985.patch.53a130dd0673@nixpkgs.nixlore.dev>
References: <30985@nixpkgs.nixlore.dev> <30985.patch.53a130dd0673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30985#discussion_r148620903
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykde4/default.nix b/pkgs/development/python-modules/pykde4/default.nix
> @@ -0,0 +1,49 @@
> +{ kdelibs4, pythonPackages, kdepimlibs, shared_desktop_ontologies,

can you list the actual dependencies instead of the package set
