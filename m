From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipv6 privacy extensions
Date: Sun, 09 Jun 2019 10:19:20 +0000
Message-ID: <62835.rc291832976@nixpkgs.nixlore.dev>
In-Reply-To: <62835.rc291747869@nixpkgs.nixlore.dev>
References: <62835@nixpkgs.nixlore.dev> <62835.rc291747869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62835#discussion_r291832976
X-GitHub-Login: worldofpeace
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

I was trying to make it appear the same as in the option search https://nixos.org/nixos/options.html#networking.interfaces.+prefertempaddress
