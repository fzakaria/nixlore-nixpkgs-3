From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 17:15:38 +0000
Message-ID: <89034.rc431309779@nixpkgs.nixlore.dev>
In-Reply-To: <89034.rc431305005@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.rc431305005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431309779
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    version = cryptographyVersion;
> +    src = fetchPypi {
> +      inherit version;
> +      pname = o.pname;
> +      sha256 = "0vlqy2pki0fh1h6l6cbb43z3g2n9fv0849dzb5gqwjv0bkpx7b0c";
> +    };
> +  });
> +in

Okay, I wasn't aware of that but it seems that 2.9.1 works as well.
