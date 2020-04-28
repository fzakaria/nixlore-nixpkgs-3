From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: document packaging icon themes
Date: Tue, 28 Apr 2020 15:55:19 +0000
Message-ID: <86198.rc416729616@nixpkgs.nixlore.dev>
In-Reply-To: <86198.rc416650367@nixpkgs.nixlore.dev>
References: <86198@nixpkgs.nixlore.dev> <86198.rc416650367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86198#discussion_r416729616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -40,6 +40,23 @@
>     </para>
>    </section>
> 
> +  <section xml:id="ssec-icon-theme-packaging">
> +    <title>Packaging icon themes</title>
> +

I think separate section is fine, since there is not much overlap between apps and themes.
