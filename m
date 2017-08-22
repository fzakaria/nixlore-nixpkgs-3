From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openfst: init at 1.6.3
Date: Tue, 22 Aug 2017 02:12:03 +0000
Message-ID: <28430.rc134370981@nixpkgs.nixlore.dev>
In-Reply-To: <28430.rc134366778@nixpkgs.nixlore.dev>
References: <28430@nixpkgs.nixlore.dev> <28430.rc134366778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28430#discussion_r134370981
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +      pattern matching, string processing, machine learning, information extraction and retrieval among others
> +    '';
> +    homepage = http://www.openfst.org/twiki/bin/view/FST/WebHome;
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ stdenv.lib.maintainers.dfordivam ];
> +    platforms = stdenv.lib.platforms.linux;
> +  };
> +}

Just curious.. why new line here?
