From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: document new default ntp service in release notes
Date: Sun, 18 Dec 2016 11:25:07 +0000
Message-ID: <21257.rc92939141@nixpkgs.nixlore.dev>
In-Reply-To: <21257.rc92938885@nixpkgs.nixlore.dev>
References: <21257@nixpkgs.nixlore.dev> <21257.rc92938885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21257#discussion_r92939141
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -77,6 +77,17 @@ following incompatible changes:</para>
>       or attribute sets as specified in parsoid's documentation.
>      </para>
>    </listitem>
> +
> +  <listitem>
> +    <para>
> +      NixOS uses now <literal>systemd-timesyncd</literal> as default service to

fixed
