From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.12
Date: Tue, 01 Dec 2026 18:44:29 +0000
Message-ID: <594509.rc4759147149@nixpkgs.nixlore.dev>
In-Reply-To: <594509.patch.b6ebdcb8c8f2@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.patch.b6ebdcb8c8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r4759147149
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201184429.V5eFwFnZL3gr8amo6IKqTwaAIf4P76pE-UNr6hswy4Q@z>

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -10,10 +10,16 @@
> [...]
> +  unzip,
> +  patchelf,
>    gnupg,
>    coreutils,
> -  tor,
> +  util-linux,
> +
> +  # The libraries which the Tor expert bundle of the .deb expects from the

It looks like there's a typo in this comment.

... the Tor expert bundle of the .deb...
