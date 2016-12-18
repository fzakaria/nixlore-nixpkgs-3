From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: document new default ntp service in release notes
Date: Sun, 18 Dec 2016 11:06:00 +0000
Message-ID: <21257.rc92938891@nixpkgs.nixlore.dev>
In-Reply-To: <21257.patch.5e8b0ab417cb@nixpkgs.nixlore.dev>
References: <21257@nixpkgs.nixlore.dev> <21257.patch.5e8b0ab417cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21257#discussion_r92938891
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -77,6 +77,17 @@ following incompatible changes:</para>
> [...]
>      </para>
>    </listitem>
> +
> +  <listitem>
> +    <para>
> +      NixOS uses now <literal>systemd-timesyncd</literal> as default service to
> +      synchronize system time with a remote NTP server instead of
> +      <literal>ntpd</literal>. The old behavior can be restored by set

Possible typo: "by set", perhaps should be "setting"
