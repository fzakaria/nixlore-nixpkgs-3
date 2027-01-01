From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 20:27:06 +0000
Message-ID: <610247.rc5118734662@nixpkgs.nixlore.dev>
In-Reply-To: <610247.rc5118729774@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.rc5118729774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118734662
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101202706.aHs1QPUoqboFeyOBTJsmcXpAA5ApZtJUJY-E__6M_uk@z>

> diff --git a/pkgs/applications/emulators/box86/default.nix b/pkgs/applications/emulators/box86/default.nix
> @@ -7,12 +7,11 @@
> [...]
> +  hello,
> +  pkgsCross,
> +  hello-x86_32 ? if stdenv.hostPlatform.isx86_32 then hello else pkgsCross.gnu32.hello,
>  }:
>  
> -# Currently only supported on specific archs
> -assert withDynarec -> stdenv.hostPlatform.isAarch32;
> -

Could you try speaking to me in complete sentences? Which commit should this go into? And could you perhaps use a different tone?
