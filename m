From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl.sh: init at 2.9.5-1
Date: Sun, 24 Sep 2017 14:58:49 +0000
Message-ID: <29694.rc140658635@nixpkgs.nixlore.dev>
In-Reply-To: <29694.rc140632801@nixpkgs.nixlore.dev>
References: <29694@nixpkgs.nixlore.dev> <29694.rc140632801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29694#discussion_r140658635
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    # Copy etc folder
> +    cp -r etc/ $out/
> +
> +    # Copy script
> +    cp testssl.sh $out/bin/testssl.sh
> +
> +    # Make wrapper to let the script know where the etc folder is

I'll fix this and the notes above in an amend :)
