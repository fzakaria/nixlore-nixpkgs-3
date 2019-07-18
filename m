From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: 0.7.0-alpha -> 2019-06-09
Date: Thu, 18 Jul 2019 11:06:44 +0000
Message-ID: <64587.rc304859301@nixpkgs.nixlore.dev>
In-Reply-To: <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
References: <64587@nixpkgs.nixlore.dev> <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64587#discussion_r304859301
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
> @@ -1,102 +1,72 @@
> [...]
> -  CrabNet = fetchFromGitHub {
> +  compatHash = "292536439eeda58becdb7e441fe2e61ebb74529e";
> +  rakNet = fetchFromGitHub {
>      owner = "TES3MP";
>      repo = "CrabNet";
> -    rev = "ab1306050fe0f5b0f9c4f56893a79e56a9459567";
> -    sha256 = "03q76pjv9mdi7w832b23q1mj4r2wb0hsnh4kpvwai607g04l0pp0";
> +    rev = "4eeeaad2f6c11aeb82070df35169694b4fb7b04b";

Let's add a comment saying this revision is just latest master, to ease update.
