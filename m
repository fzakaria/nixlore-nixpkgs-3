From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-junit-report: init at 2018-06-14 (385fac0ce9a)
Date: Sat, 27 Oct 2018 13:32:20 +0000
Message-ID: <48318.rc228713087@nixpkgs.nixlore.dev>
In-Reply-To: <48318.patch.219c77bf9b25@nixpkgs.nixlore.dev>
References: <48318@nixpkgs.nixlore.dev> <48318.patch.219c77bf9b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48318#discussion_r228713087
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-junit-report/default.nix b/pkgs/development/tools/go-junit-report/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "go-junit-report";
> +    sha256 = "109zs8wpdmc2ijc2khyqija8imay88ka6v50xvrpnnwnd3ywckxi";
> +  };
> +
> +  # TODO: goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "Converts go test output to an xml report, suitable for applications that expect junit xml reports (e.g. Jenkins).";

Can you remove the period at the end of the description please?
(as per [nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes))
