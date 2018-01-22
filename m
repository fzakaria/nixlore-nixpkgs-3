From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Mon, 22 Jan 2018 23:55:07 +0000
Message-ID: <34156.rc163106883@nixpkgs.nixlore.dev>
In-Reply-To: <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163106883
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/star/default.nix b/pkgs/applications/science/biology/star/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/bin
> +    cp STAR STARlong $out/bin
> +  '';
> +  
> +  meta = with stdenv.lib; {
> +    description = "Spliced Transcripts Alignment to a Reference";
> +    homepage = https://github.com/alexdobin/STAR;
> +    license = licenses.gpl3;

It should be `gpl3Plus`.
