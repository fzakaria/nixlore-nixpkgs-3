From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 02 Jul 2017 12:10:21 +0000
Message-ID: <25955.rc125181726@nixpkgs.nixlore.dev>
In-Reply-To: <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev> <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#discussion_r125181726
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -243,5 +243,218 @@ set of packages.
> [...]
> +
> +  </section>
> +
> +  <section xml:id="sec-gnu-info-setup">
> +    <title>GNU info setup</title>
> +
> +    <para>
> +      Configuring GNU info is a little bit trickier than man pages. To work

Qualifications about difficulty are a waste of words.

To let GNU Info display our <info pages/documentation/whatever> it needs this information indexed in a database, which is done as followed:
