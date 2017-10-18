From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Wed, 18 Oct 2017 12:13:27 +0000
Message-ID: <30473.rc145394856@nixpkgs.nixlore.dev>
In-Reply-To: <30473.patch.37210d4938cd@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev> <30473.patch.37210d4938cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#discussion_r145394856
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
> @@ -0,0 +1,70 @@
> +{ pkgs

do not pass in `pkgs`
