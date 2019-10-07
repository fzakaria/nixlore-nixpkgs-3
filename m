From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 19.09 notes: document timesyncd issue
Date: Mon, 07 Oct 2019 14:21:16 +0000
Message-ID: <70630.rc332046737@nixpkgs.nixlore.dev>
In-Reply-To: <70630.rc332046265@nixpkgs.nixlore.dev>
References: <70630@nixpkgs.nixlore.dev> <70630.rc332046265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70630#discussion_r332046737
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -530,6 +530,17 @@
>        The <literal>nodejs-11_x</literal> package has been removed as it's EOLed by upstream.
>       </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       Because of the systemd upgrade,
> +       <program>systemd-timesyncd</program> will no longer work correctly if

Yes, will do the first, but I'm against removing the second — it won't work if it's set to "19.09" for instance.
