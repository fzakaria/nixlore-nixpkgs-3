From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Thu, 24 Dec 2026 09:06:19 +0000
Message-ID: <605890.rc5044347493@nixpkgs.nixlore.dev>
In-Reply-To: <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5044347493
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090619.BARJLqw1ZtcRerozjnhUA-ZOgtdMGSt_iC3IlbcSPEs@z>

> diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  undmg,
> +
> +  # Install check: compares the version with the app's Info.plist
> +  versionCheckHook,
> +  writeShellScript,
> +  re-plistbuddy,
> +
> +  # Only used by passthru.updateScript

```suggestion
  # passthru
```
