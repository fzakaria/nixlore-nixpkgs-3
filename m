From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add authorizedKeysCommand and authorizedKeysCommandUser options
Date: Fri, 13 Mar 2020 00:55:31 +0000
Message-ID: <82413.rc391978099@nixpkgs.nixlore.dev>
In-Reply-To: <82413.patch.dbe59eca8402@nixpkgs.nixlore.dev>
References: <82413@nixpkgs.nixlore.dev> <82413.patch.dbe59eca8402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82413#discussion_r391978099
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -28,6 +28,15 @@
>       PHP now defaults to PHP 7.4, updated from 7.3.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Two new options, <literal>authorizedKeysCommand</literal> and

(nitpick) it would be great if you could linkify those options using `<link linkend="opt-path.to.option">option-name</link>` here.
