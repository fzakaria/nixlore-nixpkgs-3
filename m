From: "pashashocky" <pashashocky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Wed, 18 Dec 2019 00:22:56 +0000
Message-ID: <75106.rc359097496@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc357443180@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc357443180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r359097496
X-GitHub-Login: pashashocky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sentencepiece/default.nix b/pkgs/development/libraries/sentencepiece/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake gperftools ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/google/sentencepiece;
> +    description = "Unsupervised text tokenizer for Neural Network-based text generation";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

@jonringer am i missing something with the checks? aarch64-linux seems to be failing for some reason...
