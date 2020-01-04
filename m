From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial_4: init at 4.9.1
Date: Sat, 04 Jan 2020 15:22:07 +0000
Message-ID: <76903.rc363040469@nixpkgs.nixlore.dev>
In-Reply-To: <76903.patch.0e12a91647ee@nixpkgs.nixlore.dev>
References: <76903@nixpkgs.nixlore.dev> <76903.patch.0e12a91647ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76903#discussion_r363040469
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/4.9.nix b/pkgs/applications/version-management/mercurial/4.9.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = {
> +    inherit (mercurialSrc.meta) version;
> +    description = "A fast, lightweight SCM system for very large distributed projects";
> +    homepage = https://www.mercurial-scm.org;
> +    downloadPage = https://www.mercurial-scm.org/release/;
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = [ stdenv.lib.maintainers.eelco ];

Will you maintain this one instead?
