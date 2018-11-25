From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Sun, 25 Nov 2018 10:59:19 +0000
Message-ID: <47747.rc236068843@nixpkgs.nixlore.dev>
In-Reply-To: <47747.patch.ed6a60de1e08@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.patch.ed6a60de1e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r236068843
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -139,6 +139,23 @@
> [...]
> +    <para>
> +     Additionally, you can enable to
> +     <link xlink:href="https://matomo.org/docs/privacy/#step-2-delete-old-visitors-logs">
> +      delete old visitor logs
> +     </link> at <literal>Administration > System > Privacy</literal>,
> +     but make sure that you run <literal>systemctl start matomo-archive-processing.service</literal>
> +     at least once without errors if you have already collected data before,
> +     so that the reports get archived before they source data gets deleted.

they -> the ?
