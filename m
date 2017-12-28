From: "oida" <oida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Thu, 28 Dec 2017 20:45:15 +0000
Message-ID: <33141.rc158997001@nixpkgs.nixlore.dev>
In-Reply-To: <33141.rc158983235@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev> <33141.rc158983235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#discussion_r158997001
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/anarchism/default.nix b/pkgs/misc/anarchism/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +      The Anarchist FAQ is an excellent source of information regarding
> +      Anarchist (libertarian socialist) theory and practice. It covers all major
> +      topics, from the basics of Anarchism to very specific discussions of
> +      politics, social organization, and economics.
> +    '';
> +    homepage = http://www.anarchistfaq.org;
> +    license = stdenv.lib.licenses.gpl2;

Both can be applied: "Permission is granted to copy, distribute and/or modify this document under the terms of the GNU Free Documentation License, Version 1.1 or any later version published by the Free Software Foundation, and/or the terms of the GNU General Public License, Version 2.0 or any later version published by the Free Software Foundation." http://www.anarchism.pageabode.com/afaq/intro.html
