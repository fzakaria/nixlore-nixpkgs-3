From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: init at 20170719 and corresponding NixOS module
Date: Tue, 03 Oct 2017 15:12:39 +0000
Message-ID: <30050.rc142431538@nixpkgs.nixlore.dev>
In-Reply-To: <30050.patch.62e73a75f120@nixpkgs.nixlore.dev>
References: <30050@nixpkgs.nixlore.dev> <30050.patch.62e73a75f120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30050#discussion_r142431538
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Windows KMS (Key Management Service) server written in Python";
> +    homepage    = "https://forums.mydigitallife.info/threads/50234-Emulated-KMS-Servers-on-non-Windows-platforms/page2?p=840410&viewfull=1#post840410";
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ peterhoeg ];
> +    platforms   = platforms.unix;

Not needed
