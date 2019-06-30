From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: write config to additional config file
Date: Sun, 30 Jun 2019 14:15:45 +0000
Message-ID: <63900.rc298836333@nixpkgs.nixlore.dev>
In-Reply-To: <63900.patch.3944aa051ca5@nixpkgs.nixlore.dev>
References: <63900@nixpkgs.nixlore.dev> <63900.patch.3944aa051ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63900#discussion_r298836333
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -87,35 +94,24 @@
> [...]
> -  </para>
> -
> -  <para>
> -   Right now app installation and configuration is done imperatively in the nextcloud web ui or via the <literal>nextcloud-occ</literal> command line utility.
> -   You can activate auto updates for your apps via
> -   <literal><link linkend="opt-services.nextcloud.autoUpdateApps.enable">services.nextcloud.autoUpdateApps</link></literal>.
> -  </para>
> +   and can cause unwanted side-effects!</para>

You could link to #49783 as a place for discussion in case anyone has questions.
