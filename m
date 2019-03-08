From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tayga: init at 0.9.2
Date: Fri, 08 Mar 2019 20:38:32 +0000
Message-ID: <57048.rc263922197@nixpkgs.nixlore.dev>
In-Reply-To: <57048.rc263597501@nixpkgs.nixlore.dev>
References: <57048@nixpkgs.nixlore.dev> <57048.rc263597501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57048#discussion_r263922197
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tayga/default.nix b/pkgs/tools/networking/tayga/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      IPv6 packets with the kernel.
> +      It is intended to provide production-quality NAT64 service
> +      for networks where dedicated NAT64 hardware would be overkill.
> +    '';
> +    homepage = http://www.litech.org/tayga;
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.0x4A6F ];
> +    platforms = platforms.unix;

So back to linux only for now.
