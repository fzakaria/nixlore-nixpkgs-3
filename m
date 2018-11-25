From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Sun, 25 Nov 2018 11:00:13 +0000
Message-ID: <47747.rc236068871@nixpkgs.nixlore.dev>
In-Reply-To: <47747.patch.ed6a60de1e08@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.patch.ed6a60de1e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r236068871
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo-doc.xml b/nixos/modules/services/web-apps/matomo-doc.xml
> @@ -46,9 +46,30 @@
> [...]
> +  <para>
> +   With automatic archive processing, you can now also enable to
> +   <link xlink:href="https://matomo.org/docs/privacy/#step-2-delete-old-visitors-logs">
> +    delete old visitor logs
> +   </link> at <literal>Administration > System > Privacy</literal>,
> +   but make sure that you run <literal>systemctl start matomo-archive-processing.service</literal>
> +   at least once without errors if you have already collected data before,
> +   so that the reports get archived before they source data gets deleted.

they -> the
