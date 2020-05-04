From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: init at alpha-0.5.1
Date: Mon, 04 May 2020 19:09:33 +0000
Message-ID: <76519.rc419663834@nixpkgs.nixlore.dev>
In-Reply-To: <76519.rc419642015@nixpkgs.nixlore.dev>
References: <76519@nixpkgs.nixlore.dev> <76519.rc419642015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76519#discussion_r419663834
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Experimental terminal mail client aiming for configurability and extensibility with sane defaults";
> +    homepage = "https://meli.delivery";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ "0x4A6F" matthiasbeyer erictapen ];
> +    platforms = platforms.linux;

ofborg says yes, but I have no hardware to test the build on.
