From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 11:39:36 +0000
Message-ID: <69088.rc326127450@nixpkgs.nixlore.dev>
In-Reply-To: <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326127450
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    # The sha256 value was obtained by running:
> +    # nix-prefetch-git https://github.com/parkouss/webmacs --fetch-submodules --rev 6d92ae8c2bf82cce854f34cb3d762932fe7fdc8b
> +    # where the --rev given to nix-prefetch-git is the same as
> +    # the rev variable in this set, at the time this comment was written :-)
> +
> +    sha256 = "1hzb9341hybgrqcy1w20hshm6xaiby4wbjpjkigf4zq389407368";
> +
> +    # Careful (at the time of writing, 2019-07-01) forgetting the

Feel these comments aren't necessary as most people get hashes by "fail on first try" anyway
