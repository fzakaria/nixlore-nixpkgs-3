From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.autoUpdateApps
Date: Tue, 21 May 2019 10:27:54 +0000
Message-ID: <61717.rc285956783@nixpkgs.nixlore.dev>
In-Reply-To: <61717.patch.49f05a176043@nixpkgs.nixlore.dev>
References: <61717@nixpkgs.nixlore.dev> <61717.patch.49f05a176043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61717#discussion_r285956783
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -111,5 +111,11 @@
>     <link xlink:href="https://github.com/NixOS/nixpkgs/issues/49783">#49783</link>,
>     for now it's unfortunately necessary to manually work around these issues.
>    </para>
> +
> +  <para>
> +   Right now app installation and configuration is done imperatively in the nextcloud web ui or via the <literal>nextcloud-occ</literal> command line utility.
> +   You can activate auto updates for your apps via
> +   <literal><link linkend="opt-services.nextcloud.autoUpdateApps">services.nextcloud.autoUpdateApps</link></literal>.

```suggestion
   <literal><link linkend="opt-services.nextcloud.autoUpdateApps.enable">services.nextcloud.autoUpdateApps</link></literal>.
```
