From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Fri, 15 Sep 2017 19:24:24 +0000
Message-ID: <29335.rc139231036@nixpkgs.nixlore.dev>
In-Reply-To: <29335.rc139208730@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev> <29335.rc139208730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#discussion_r139231036
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -12,11 +12,10 @@ mkChromiumDerivation (base: rec {
>    sandboxExecutableName = "__chromium-suid-sandbox";
>  
>    installPhase = ''
> -    mkdir -p "$libExecPath/swiftshader"
> +    mkdir -p "$libExecPath/chromium"

oh .. I only saw `already contains chromium` now .. that seems fishy ...
