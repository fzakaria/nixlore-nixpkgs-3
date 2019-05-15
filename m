From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Wed, 15 May 2019 12:36:19 +0000
Message-ID: <61114.rc284231903@nixpkgs.nixlore.dev>
In-Reply-To: <61114.rc283160509@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.rc283160509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r284231903
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/test.nix b/pkgs/development/ruby-modules/with-packages/test.nix
> @@ -0,0 +1,94 @@
> [...]
> +    actionpack = "require 'action_pack'";
> +    actionview = "require 'action_view'";
> +    activejob = "require 'active_job'";
> +    activemodel = "require 'active_model'";
> +    activerecord = "require 'active_record'";
> +    activestorage = "require 'active_storage'";
> +    activesupport = "require 'active_support'";
> +    atk = "puts 'skip'";

Still trying to figure out why `propagatedBuildInputs` aren't being propagated... might be related to `buildEnv`.
