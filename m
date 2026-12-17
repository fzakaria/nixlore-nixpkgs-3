From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 22:16:19 +0000
Message-ID: <603919.rc4969992270@nixpkgs.nixlore.dev>
In-Reply-To: <603919.patch.86d868eedf05@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev> <603919.patch.86d868eedf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#discussion_r4969992270
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217221619.LPYXH10sAN8gGeM00Rx_h3WkXiR33wez3lc4LbGxtrQ@z>

> diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Turn Android devices into high-performance secondary monitors for Linux";
> +    homepage = "https://orbiscreen.com";
> +    changelog = "https://github.com/shadow-x78/orbiscreen/releases";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ ];

New packages without maintainers are not accepted; please add yourself in a separate commit by following the instructions in [maintainers/README.md](https://github.com/NixOS/nixpkgs/tree/master/maintainers/README.md). (Please add it as the first commit in this PR instead of in another PR.)
