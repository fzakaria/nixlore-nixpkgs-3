From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc/releases: update the docs as promised
Date: Thu, 30 Apr 2020 00:55:24 +0000
Message-ID: <86368.rc417696383@nixpkgs.nixlore.dev>
In-Reply-To: <86368.rc417693771@nixpkgs.nixlore.dev>
References: <86368@nixpkgs.nixlore.dev> <86368.rc417693771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86368#discussion_r417696383
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -180,76 +192,140 @@
> [...]
> -      --format=%an|sort|uniq -c|sort -rn</literal>
> +      Create a new topic on <link xlink:href="https://discourse.nixos.org/">the Discourse instance</link> to announce the release.
>       </para>
>      </listitem>
> +   </orderedlist>
> +
> +   <para>
> +    You should include the following information: - Number of commits for the release: <literal>bash git log release-19.03..release-19.09 --format=%an | wc -l</literal>

yeah, that's not right. It's like an amalgamation of markdown and docbook. Rather disturbing, it might upset my sleep pattern.
