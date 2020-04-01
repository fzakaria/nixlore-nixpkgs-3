From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 16:04:05 +0000
Message-ID: <83896.rc401730960@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401681138@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401681138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401730960
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -125,6 +125,71 @@
> [...]
> +       has added the <literal>opcache</literal> extension as an additional extension.
> +
> +       All native PHP extensions are available under <package><![CDATA[php.packages.exts.<name?>]]></package>.
> +     </para>
> +     <para>
> +       Since we have a smaller base package that we base the main <literal>php</literal> on a
> +       smaller base package we've decided to remove a big bunch of options to make the main
> +       PHP derivation much easier to work with.

I've re-written this to make more sense.

The project to do this has been big we've gone back and forth on a bunch of things a couple of times while working on it. It has resulted in things (especially descriptions) that may be outdated here and there. :-)
