From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Fri, 15 Mar 2019 17:07:14 +0000
Message-ID: <57699.rc266071187@nixpkgs.nixlore.dev>
In-Reply-To: <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266071187
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/matrix.xml b/nixos/doc/manual/configuration/matrix.xml
> @@ -0,0 +1,183 @@
> [...]
> +   For more information, please refer to the
> +   <link xlink:href="https://github.com/matrix-org/synapse#synapse-installation">
> +    installation instructions of Synapse
> +   </link>.
> +   <programlisting>
> +    let
> +      fqdn = let
> +        join = hostName: domain: hostName + optionalString (domain != null) ".${domain}";

Potentially personal opinion ahead: I feel that this `let` should be after the line break. Feel free to ignore, though, we still don't have any kind of style guide for the time being.
