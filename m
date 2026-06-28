From: "sometreee" <sometreee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 28 Jun 2026 14:30:31 +0000
Message-ID: <533760.rc3488030266@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3488030266
X-GitHub-Login: sometreee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260628143031.--8YHZEBG2rwVkp8PuEFXrK7TO9jyiWBlpXq7qprhn4@z>

> diff --git a/nixos/modules/services/web-apps/oxibooru.md b/nixos/modules/services/web-apps/oxibooru.md
> @@ -0,0 +1,66 @@
> [...]
> +
> +## Reverse proxy configuration {#module-services-oxibooru-reverse-proxy-configuration}
> +
> +The preferred method to run this service is behind a reverse proxy not to expose an open port. For example, here is a minimal Nginx configuration:
> +
> +```nix
> +{
> +  services.szurubooru = {

is this supposed to still be szurubooru?
