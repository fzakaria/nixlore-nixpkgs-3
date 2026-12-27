From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.localthings: 0.41.0 -> 0.42.0
Date: Sun, 27 Dec 2026 20:40:52 +0000
Message-ID: <604878.rc5068370400@nixpkgs.nixlore.dev>
In-Reply-To: <604878.rc5067753737@nixpkgs.nixlore.dev>
References: <604878@nixpkgs.nixlore.dev> <604878.rc5067753737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604878#discussion_r5068370400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/localthings/package.nix b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
> @@ -2,45 +2,44 @@
>    buildHomeAssistantComponent,
>    cbor2,
>    fetchFromGitHub,
> +  home-assistant,
> +  homeassistant,

That currently makes no difference. Certainly not with regard to `passthru.getPackages` and `passthru.python3Packages`.
