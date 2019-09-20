From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meli: init at pre-alpha-0.3.2
Date: Fri, 20 Sep 2019 21:29:53 +0000
Message-ID: <69169.rc326809629@nixpkgs.nixlore.dev>
In-Reply-To: <69169.patch.d1d00f1643a9@nixpkgs.nixlore.dev>
References: <69169@nixpkgs.nixlore.dev> <69169.patch.d1d00f1643a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69169#discussion_r326809629
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ openssl dbus ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Experimental terminal mail client aiming for configurability and extensibility with sane defaults";
> +    homepage = "https://meli.delivery";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers."0x4A6F" ];

Feel free to add me here as well
