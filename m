From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Sun, 20 Oct 2019 18:30:04 +0000
Message-ID: <71378.rc336790571@nixpkgs.nixlore.dev>
In-Reply-To: <71378.rc336790498@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.rc336790498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r336790571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-my/default.nix b/pkgs/applications/version-management/git-and-tools/git-my/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    install -Dm755 -t "$out"/bin ./git-my
> +  '';
> +
> +  meta = let inherit (stdenv) lib; in {
> +    description =
> +      "List remote branches if they're merged and/or available locally";
> +    homepage = https://github.com/davidosomething/git-my;
> +    license = lib.licenses.free;

added an issue for him to add a proper license https://github.com/davidosomething/git-my/issues/3
