From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Thu, 01 Feb 2018 12:05:49 +0000
Message-ID: <33853.rc165337551@nixpkgs.nixlore.dev>
In-Reply-To: <33853.rc165312967@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev> <33853.rc165312967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#discussion_r165337551
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontStrip = true;
> +
> +  meta = {
> +    description = "A SSH CA management suite";
> +    homepage = "https://gravitational.com/teleport/";
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ stdenv.lib.maintainers.tomberek ];

I'm all good staying out of this one - I'm not affiliated with Teleport, my other PR was just to get it into the repo for ease of use.

If there's an update that needs repacking in the future I'm happy to step up as a contributor / maintainer then and help out.
