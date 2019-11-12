From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Tue, 12 Nov 2019 18:04:20 +0000
Message-ID: <69153.rc345360003@nixpkgs.nixlore.dev>
In-Reply-To: <69153.rc344383392@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev> <69153.rc344383392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#discussion_r345360003
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keepkey_agent/default.nix b/pkgs/development/python-modules/keepkey_agent/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    keepkey libagent setuptools wheel
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Using KeepKey as hardware-based SSH/PGP agent";
> +    homepage = https://github.com/romanz/trezor-agent;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ hkjn np mmahut ];

Let's continue over in the other conversation for `ledger_agent` since it's about the same topic.
