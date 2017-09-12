From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tools/system/supervise: init at 1.0.0
Date: Tue, 12 Sep 2017 07:40:27 +0000
Message-ID: <29091.rc138272694@nixpkgs.nixlore.dev>
In-Reply-To: <29091.patch.909bbe8881d8@nixpkgs.nixlore.dev>
References: <29091@nixpkgs.nixlore.dev> <29091.patch.909bbe8881d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29091#discussion_r138272694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/supervise/default.nix b/pkgs/tools/system/supervise/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cp supervise unlinkwait -t $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/catern/supervise;
> +    description = "A minimal unprivileged process supervisor making use of modern Linux features";
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

Do you want to maintain this package?
