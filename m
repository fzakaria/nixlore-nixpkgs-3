From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: move zsh setopt
Date: Sat, 08 Jun 2019 18:21:30 +0000
Message-ID: <58012.rc291815290@nixpkgs.nixlore.dev>
In-Reply-To: <58012.patch.82ad143a5123@nixpkgs.nixlore.dev>
References: <58012@nixpkgs.nixlore.dev> <58012.patch.82ad143a5123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58012#discussion_r291815290
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -131,6 +131,15 @@
>        and <option>services.limesurvey.virtualHost</option> options.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The setopt declarations will be evaluated at the end of zshrc, so any code in interactiveShellInit,

I guess it's better to say `<literal>/etc/zshrc</literal>` here. Should've mentioned that previously, sorry.
