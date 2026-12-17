From: "justjakka" <justjakka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugins.listenbrainz-sync: init at 1.0.1
Date: Thu, 17 Dec 2026 07:35:09 +0000
Message-ID: <603119.rc4958734548@nixpkgs.nixlore.dev>
In-Reply-To: <603119.rc4954587895@nixpkgs.nixlore.dev>
References: <603119@nixpkgs.nixlore.dev> <603119.rc4954587895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603119#discussion_r4958734548
X-GitHub-Login: justjakka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix b/pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "listenbrainz-sync";
> +  bundleName = "listenbrainz-sync";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "egecelikci";
> +    repo = "navidrome-listenbrainz-plugin";
> +    tag = "v${finalAttrs.version}";

fixed
