From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipv6 privacy extensions
Date: Fri, 07 Jun 2019 20:43:24 +0000
Message-ID: <62835.rc291747869@nixpkgs.nixlore.dev>
In-Reply-To: <62835.patch.ab225fc1ab94@nixpkgs.nixlore.dev>
References: <62835@nixpkgs.nixlore.dev> <62835.patch.ab225fc1ab94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62835#discussion_r291747869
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

```suggestion
     <option>networking.interfaces.<name?>.preferTempAddress</option> was
```
