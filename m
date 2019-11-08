From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Fri, 08 Nov 2019 21:59:30 +0000
Message-ID: <69153.rc344383411@nixpkgs.nixlore.dev>
In-Reply-To: <69153.patch.a75f3883effe@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev> <69153.patch.a75f3883effe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#discussion_r344383411
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledger_agent/default.nix b/pkgs/development/python-modules/ledger_agent/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ledgerblue libagent setuptools wheel
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Using Ledger as hardware-based SSH/PGP agent";
> +    homepage = https://github.com/romanz/trezor-agent;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ hkjn np mmahut ];

is this right? you just added a package, but have 2 other maintainers?
