From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Sat, 16 Mar 2019 12:06:54 +0000
Message-ID: <57699.rc266199149@nixpkgs.nixlore.dev>
In-Reply-To: <57699.rc266027201@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.rc266027201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266199149
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/matrix.xml b/nixos/doc/manual/configuration/matrix.xml
> @@ -0,0 +1,183 @@
> [...]
> +   while the rest stays on <literal>jellyfish.nixos.org</literal>
> +   with no other changes required.
> +  </para>
> +
> +  <para>
> +   If you want to run a server with public registration by anybody,
> +   you can then enable
> +   <option>services.matrix-synaspe.enable_registration = true;</option>.

Fixed.
