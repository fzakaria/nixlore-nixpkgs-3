From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: init at alpha-0.5.1
Date: Mon, 04 May 2020 19:22:32 +0000
Message-ID: <76519.rc419671131@nixpkgs.nixlore.dev>
In-Reply-To: <76519.patch.4752e21de0c6@nixpkgs.nixlore.dev>
References: <76519@nixpkgs.nixlore.dev> <76519.patch.4752e21de0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76519#discussion_r419671131
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    gzip < meli.conf.5 > $out/share/man/man5/meli.conf.5.gz
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Experimental terminal mail client aiming for configurability and extensibility with sane defaults";
> +    homepage = "https://meli.delivery";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ "0x4A6F" matthiasbeyer erictapen ];

Should be maintainers."0x4A6F".
