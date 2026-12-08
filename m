From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 19:42:55 +0000
Message-ID: <565770.rc4846656091@nixpkgs.nixlore.dev>
In-Reply-To: <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4846656091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208194255.ivPSm1rbQ-ZOoW4fNn2RfjNnjv3SG_sc8oV2HtaYQBU@z>

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -320,18 +331,81 @@ in
> [...]
> +          The configurations of additional Fail2ban "filters", which specify
> +          how log files are processed to extract authentication failures.
> +
> +          The resulting configuration files have a `.local` suffix, which
> +          results in filters distributed alongside Fail2ban being
> +          overridden (but not replaced) should they carry the same name.
> +
> +          IMPORTANT: When specifying multiline values make sure all lines

same
