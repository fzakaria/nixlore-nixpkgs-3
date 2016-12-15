From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_cmds: init at 198
Date: Thu, 15 Dec 2016 03:18:51 +0000
Message-ID: <21133.rc92537744@nixpkgs.nixlore.dev>
In-Reply-To: <21133.rc92360630@nixpkgs.nixlore.dev>
References: <21133@nixpkgs.nixlore.dev> <21133.rc92360630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21133#discussion_r92537744
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -40,6 +40,7 @@ let
>        basic_cmds    = "55";
>        adv_cmds      = "163";
>        file_cmds     = "264.1.1";
> +      shell_cmds    = "198";

good catch. should be fixed
