From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipv6 privacy extensions
Date: Sun, 09 Jun 2019 09:48:44 +0000
Message-ID: <62835.rc291832233@nixpkgs.nixlore.dev>
In-Reply-To: <62835.rc291747869@nixpkgs.nixlore.dev>
References: <62835@nixpkgs.nixlore.dev> <62835.rc291747869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62835#discussion_r291832233
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -112,6 +112,19 @@
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +     IPv6 Privacy Extensions are now enabled by default for undeclared
> +     interfaces. The previous behaviour was quite misleading — even though
> +     the default value for
> +     <option>networking.interfaces.*.preferTempAddress</option> was

That's not valid XML AFAIK. I'd prefer leaving it as * to improve readability of the source.
