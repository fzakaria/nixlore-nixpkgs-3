From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: init at git-2018-01-04
Date: Wed, 21 Feb 2018 10:00:09 +0000
Message-ID: <35145.rc169584799@nixpkgs.nixlore.dev>
In-Reply-To: <35145.patch.f24ca86d5588@nixpkgs.nixlore.dev>
References: <35145@nixpkgs.nixlore.dev> <35145.patch.f24ca86d5588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35145#discussion_r169584799
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cue2pops/default.nix b/pkgs/tools/cd-dvd/cue2pops/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = ''
> +    install --directory --mode=755 $out/bin
> +    install --mode=755 cue2pops $out/bin
> +  '';
> +
> +  meta = {
> +    description = "Convert CUE to ISO suitable to POPStarter";
> +    homepage = https://github.com/makefu/cue2pops-linux;

cc @makefu
