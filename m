From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: kernel: Add linux-ck for 4.14, 4.19 and 5.0
Date: Mon, 08 Apr 2019 06:14:20 +0000
Message-ID: <59105.rc272896489@nixpkgs.nixlore.dev>
In-Reply-To: <59105.rc272854336@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev> <59105.rc272854336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105#discussion_r272896489
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -57,4 +57,31 @@ rec {
> [...]
> +      url    = http://ck.kolivas.org/patches/4.0/4.19/4.19-ck1/patch-4.19-ck1.xz;
> +      sha256 = "77863d16a08e1b3c726b6c965f1bb7c672bd7317776810121062b73f9ea26780";
> +    };
> +  };
> +
> +  ck_5_0 = rec {
> +    name = "patch-5.0-ck1.xz";
> +    patch = fetchpatch {

I have the time and resources to test-build this now... so wait for it, I'm tryin' it out.
