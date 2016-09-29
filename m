From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Thu, 29 Sep 2016 14:51:40 +0000
Message-ID: <18792.rc81155221@nixpkgs.nixlore.dev>
In-Reply-To: <18792.rc80725442@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.rc80725442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r81155221
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/parse_version.nix b/pkgs/development/interpreters/ruby/parse_version.nix
> @@ -0,0 +1,91 @@
> [...]
> +  assert test_210.gitTag == "v2_1_10";
> +
> +  assert test_240.newVersioning == true;
> +  assert test_240.postfix == "preview4";
> +  assert test_240.patch == null;
> +  assert test_240.gitTag == "v2_4_0_preview4";
> +
> +  parseVersion

see `lib/tests.nix`
