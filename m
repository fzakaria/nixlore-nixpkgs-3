From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 06 Nov 2019 15:58:49 +0000
Message-ID: <72889.rc343178104@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343178104
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/runtime-closure.nix.template b/pkgs/tools/misc/lorri/runtime-closure.nix.template
> @@ -0,0 +1,39 @@
> +# Unchanged copy of https://raw.githubusercontent.com/target/lorri/03f10395943449b1fc5026d3386ab8c94c520ee3/nix/runtime-closure.nix.template

We should add an updater (and maybe a linter) that automatically copies these.
