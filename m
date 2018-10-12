From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] now-cli: init at 11.4.6
Date: Fri, 12 Oct 2018 12:00:07 +0000
Message-ID: <48193.rc224760643@nixpkgs.nixlore.dev>
In-Reply-To: <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
References: <48193@nixpkgs.nixlore.dev> <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48193#discussion_r224760643
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    ###### zeit-pkg fixing starts here.
> +    # we're replacing plaintext js code that looks like
> +    # PAYLOAD_POSITION = '1234                  ' | 0
> +    # [...]
> +    # PRELUDE_POSITION = '1234                  ' | 0
> +    # ^-----20-chars-----^^------22-chars------^
> +    # ^-- grep points here

Nice!
