From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winusb: init at 2017-01-30
Date: Sun, 07 May 2017 07:19:07 +0000
Message-ID: <25536.rc115135893@nixpkgs.nixlore.dev>
In-Reply-To: <25536.patch.3bf31db8c282@nixpkgs.nixlore.dev>
References: <25536@nixpkgs.nixlore.dev> <25536.patch.3bf31db8c282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25536#discussion_r115135893
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/winusb/default.nix b/pkgs/tools/misc/winusb/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ gksu ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Create bootable USB disks from Windows ISO images";
> +    homepage = https://github.com/slacka/WinUSB;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ bjornfor gnidorah ];

did @bjornfor agree on this?
