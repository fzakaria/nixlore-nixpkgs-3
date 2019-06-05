From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Wed, 05 Jun 2019 10:20:28 +0000
Message-ID: <60500.rc290671703@nixpkgs.nixlore.dev>
In-Reply-To: <60500.rc290341871@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.rc290341871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r290671703
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/thanos/default.nix b/pkgs/servers/monitoring/thanos/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +       -X ${t}.Branch=unknown
> +       -X ${t}.BuildUser=nix@nixpkgs
> +       -X ${t}.BuildDate=unknown
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Highly available Prometheus setup with long term storage capabilities";
> +    homepage = https://github.com/improbable-eng/thanos;

Good point. I'll change it.
