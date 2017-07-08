From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Sat, 08 Jul 2017 02:21:24 +0000
Message-ID: <21966.rc126272113@nixpkgs.nixlore.dev>
In-Reply-To: <21966.patch.962ad88f3e95@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev> <21966.patch.962ad88f3e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#discussion_r126272113
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperd/default.nix b/pkgs/applications/virtualization/hyperd/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  src = fetchgit {
> +    inherit rev;
> +    leaveDotGit = true;
> +    deepClone = true;
> +    url = "https://github.com/hyperhq/hyperd.git";
> +    sha256 = "0d5fkc3vniyh5nkfrna2bfzaxhni6njq0h03rp2x13vm2ha78dy4";

I got `0sb6h6c7n0q0qskvylp94f4vkp9h6yjrmc2lqm78ri8p033raj5s`
