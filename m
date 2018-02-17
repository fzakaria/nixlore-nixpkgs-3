From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] solc: enable shared libs
Date: Sat, 17 Feb 2018 10:16:13 +0000
Message-ID: <33937.rc168918176@nixpkgs.nixlore.dev>
In-Reply-To: <33937.patch.e9c392983e0a@nixpkgs.nixlore.dev>
References: <33937@nixpkgs.nixlore.dev> <33937.patch.e9c392983e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33937#discussion_r168918176
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/shared_install.patch b/pkgs/development/compilers/solc/shared_install.patch
> @@ -0,0 +1,88 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

Is this your patch or is there an external source for it?
