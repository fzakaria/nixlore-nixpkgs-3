From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Sun, 01 Mar 2020 18:29:14 +0000
Message-ID: <80402.rc386129589@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r386129589
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cd $APPDIR
> +    exec ./AppRun "$@"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop chat client for Slack and Discord";
> +    homepage = "https://cancel.fm/ripcord/";
> +    license = licenses.unfreeRedistributable;

add https://cancel.fm/ripcord/shareware-redistribution/ in comment.
