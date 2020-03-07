From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] specialisation: replace nesting with named configurations
Date: Sat, 07 Mar 2020 20:13:05 +0000
Message-ID: <81848.rc389308928@nixpkgs.nixlore.dev>
In-Reply-To: <81848.patch.ec2d28e3233c@nixpkgs.nixlore.dev>
References: <81848@nixpkgs.nixlore.dev> <81848.patch.ec2d28e3233c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81848#discussion_r389308928
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -72,6 +72,38 @@
>  }</programlisting>
>      </para>
>     </listitem>
> +
> +   <listitem>

Maybe worth adding a section on how to use the new option?  I see from below that it's `/run/current-system/specialisation/NAME/bin/switch-to-configuration` instead of `fine-tune/child-#`
