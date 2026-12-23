From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Wed, 23 Dec 2026 07:37:02 +0000
Message-ID: <605890.rc5029262579@nixpkgs.nixlore.dev>
In-Reply-To: <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5029262579
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223073702.GUh4-AuDMWzB5CflrNchZYNRRRwn49yuf2S7lx9KQOw@z>

> diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  versionCheckHook,
> +  writeShellScript,
> +  re-plistbuddy,
> +  writeShellApplication,
> +  curl,
> +  cacert,
> +  common-updater-scripts,
> +}:

You really need to add a few comments in between. Otherwise, no one will understand why the inputs are arranged this way.
