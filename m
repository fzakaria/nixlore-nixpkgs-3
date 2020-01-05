From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wikidpad: init at WikidPad-2-3-beta13_01
Date: Sun, 05 Jan 2020 19:49:00 +0000
Message-ID: <57835.rc363113250@nixpkgs.nixlore.dev>
In-Reply-To: <57835.patch.b0b48bee5448@nixpkgs.nixlore.dev>
References: <57835@nixpkgs.nixlore.dev> <57835.patch.b0b48bee5448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57835#discussion_r363113250
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wikidpad/2.3.nix b/pkgs/applications/office/wikidpad/2.3.nix
> @@ -0,0 +1,38 @@
> [...]
> +    meta = {
> +      description = ''
> +        wikidPad is a Wiki-like notebook for storing your thoughts, ideas,
> +        todo lists, contacts, or anything else you can think of to write down.
> +        '';
> +      homepage = "http://wikidpad.sourceforge.net/";
> +      license = with lib.licenses; [ bsd2 asl20 ];
> +      };

Please add yourself as a maintainer in a separate commit.
