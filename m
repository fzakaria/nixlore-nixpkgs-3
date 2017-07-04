From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Tue, 04 Jul 2017 06:13:54 +0000
Message-ID: <27094.rc125395590@nixpkgs.nixlore.dev>
In-Reply-To: <27094.patch.f6a7b851d4f6@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.patch.f6a7b851d4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r125395590
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -1,85 +1,82 @@
> [...]
> -      sha256 = "1wf2spnilm0dkyw95vf57lca453sbly4r6ak3lxa8bpwhxb6lkdn";
> +      sha256 = "1hs27zw0qwgnhrz9xsmhx4ahcz885pqxxxq6h51cxhdigwvsinc1";
>      };
>  
>      meta = with stdenv.lib; {
>        homepage = http://buildbot.net/;
> -      description = "Buildbot UI";
> +      description = "Buildbot Console View Plugin";

Provides a command line interface for Buildbot
