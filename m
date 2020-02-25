From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at 0.1
Date: Tue, 25 Feb 2020 13:29:58 +0000
Message-ID: <78143.rc383877733@nixpkgs.nixlore.dev>
In-Reply-To: <78143.rc383683369@nixpkgs.nixlore.dev>
References: <78143@nixpkgs.nixlore.dev> <78143.rc383683369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78143#discussion_r383877733
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook libtool ];
> +
> +  meta = {
> +    homepage = https://github.com/cruegge/pam-gnupg;
> +    description = "Unlock GnuPG keys on login";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ 0x6d6178 ];

My bad. I am about to change Github accounts so I put my new identity there.
