From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system: make switch-to-configuration script pure
Date: Sun, 19 Nov 2017 18:36:26 +0000
Message-ID: <31805.rc151873374@nixpkgs.nixlore.dev>
In-Reply-To: <31805.patch.2f6148c7433c@nixpkgs.nixlore.dev>
References: <31805@nixpkgs.nixlore.dev> <31805.patch.2f6148c7433c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31805#discussion_r151873374
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -0,0 +1,25 @@
> +# Mutable users tests.
> +
> +import ./make-test.nix ({ pkgs, ...} : {
> +  name = "mutable-users";

Probably not the name you intended?
