From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Mon, 26 Nov 2018 11:42:18 +0000
Message-ID: <51053.rc236220833@nixpkgs.nixlore.dev>
In-Reply-To: <51053.patch.216a95454042@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.patch.216a95454042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r236220833
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -0,0 +1,91 @@
> [...]
> +    <literal><link linkend="opt-services.nextcloud.config.extraTrustedDomains">services.nextcloud.config.extraTrustedDomains</link></literal>.
> +  </para>
> + </section>
> +
> + <section xml:id="module-services-nextcloud-pitfalls-during-upgrade">
> +  <title>Pitfalls during upgrade</title>
> +  <para>
> +   Unfortunately NextCloud appears to be very stateful when it comes to managing its own configuration. The

This should be `Nextcloud` as well (no camel case)
