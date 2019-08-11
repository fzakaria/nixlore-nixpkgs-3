From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 17:44:04 +0000
Message-ID: <66482.rc312748240@nixpkgs.nixlore.dev>
In-Reply-To: <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev> <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#discussion_r312748240
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -403,6 +403,26 @@
> [...]
> +      two-digit number and a dash to simplify the ordering of the files.
> +    </para>
> +   </listitem>
> +   <listitem>
> +     <para>
> +       We now install the sysctl snippets shipped with systemd. Apart from some loose reverse path
> +       filtering and source routing filtering, this enables <literal>fq_codel</literal> as a packet
> +       scheduler to fight bufferbloat, and configures <literal>systemd-coredump</literal> properly.

I maybe should have left the above comment down a few lines. In general when it comes to release notes and setting changes, avoid [weasel words](https://en.wikipedia.org/wiki/Weasel_word).
