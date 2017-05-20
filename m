From: "htr" <htr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-inventory: init at 0.7-pre
Date: Sat, 20 May 2017 14:34:34 +0000
Message-ID: <25801.c302876924@nixpkgs.nixlore.dev>
In-Reply-To: <25801@nixpkgs.nixlore.dev>
References: <25801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25801#issuecomment-302876924
X-GitHub-Login: htr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated

On Sat, May 20, 2017 at 4:05 PM, Jörg Thalheim <notifications@github.com>
wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/networking/cluster/terraform-inventory/default.nix
> <https://github.com/NixOS/nixpkgs/pull/25801#discussion_r117610211>:
>
> > +  subPackages = [ "./" ];
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "adammck";
> +    repo = "terraform-inventory";
> +    sha256 = "0wwyi2nfyn3wfpmvj8aabn0cjba0lpr5nw3rgd6qdywy7sc3rmb1";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +    homepage = https://github.com/adammck/terraform-inventory;
> +    description = "Terraform state to ansible inventory adapter";
> +    platforms = stdenv.lib.platforms.all;
> +    license = stdenv.lib.licenses.mit;
>
> yes.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25801#discussion_r117610211>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AACbCd5OIxun_uARSSzzBqK0msBkZPuxks5r7vMVgaJpZM4NbG2X>
> .
>
