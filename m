From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes doc auto-formatting oopsies
Date: Fri, 01 Jun 2018 13:55:21 +0000
Message-ID: <41342.rc192403511@nixpkgs.nixlore.dev>
In-Reply-To: <41342.rc192399048@nixpkgs.nixlore.dev>
References: <41342@nixpkgs.nixlore.dev> <41342.rc192399048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41342#discussion_r192403511
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
> @@ -270,8 +270,8 @@
> [...]
>      <varlistentry>
> -     <term><varname>
> -        $outputInfo</varname>
> +     <term>
> +      <varname> $outputInfo</varname>
>       </term>
>       <listitem>
>        <para>

This isn't adding an extra space after `<varname>`, but condensing the run of spacing into one.
