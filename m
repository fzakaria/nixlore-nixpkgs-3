From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-pdf: init at 3.0.1
Date: Tue, 29 Sep 2020 03:51:42 +0000
Message-ID: <82270.rc496362138@nixpkgs.nixlore.dev>
In-Reply-To: <82270.patch.c1d52ea4c481@nixpkgs.nixlore.dev>
References: <82270@nixpkgs.nixlore.dev> <82270.patch.c1d52ea4c481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82270#discussion_r496362138
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +in
> +
> +{
> +
> +  options = {
> +
> +    services.printing.cups-pdf = {

Would this be nicer as an option of the cups module? I think that would be easier to find.
