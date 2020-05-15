From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Fri, 15 May 2020 21:37:55 +0000
Message-ID: <87887.rc426058654@nixpkgs.nixlore.dev>
In-Reply-To: <87887.r412982162@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.r412982162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426058654
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  name = "OTPGen";
> +
> +  meta = {
> +    description = "MULTI-PURPOSE OTP TOKEN GENERATOR WRITTEN IN C++ AND QT WITH ENCRYPTION AND SYSTEM TRAY ICON. SUPPORTS TOTP, HOTP, AUTHY AND STEAM AND CUSTOM DIGIT LENGTHS AND PERIODS.";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/magiruuvelvet/OTPGen";
> +    maintainers = [ "Scott Hamilton <sgn'dot'hamilton'at'protonmail'dot'com>" ];
> +    priority = "10";

Please do not set a priority unless you specifically need to resolve conflicts.
