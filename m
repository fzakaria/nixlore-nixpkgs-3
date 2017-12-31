From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Breaking change release note for bintools-wrapper
Date: Sun, 31 Dec 2017 12:03:23 +0000
Message-ID: <33196.rc159138892@nixpkgs.nixlore.dev>
In-Reply-To: <33196.rc159115333@nixpkgs.nixlore.dev>
References: <33196@nixpkgs.nixlore.dev> <33196.rc159115333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33196#discussion_r159138892
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
> @@ -95,6 +95,15 @@ following incompatible changes:</para>
>        <link xlink:href="https://search.nix.gsc.io/?q=stateVersion">here</link>.
>      </para>
>    </listitem>
> +  <listitem>
> +    <warning>This belongs in Nixpkgs release notes, were we to have it</warning>

I think I'd agree, simply by looking at my behaviour of grepping through both every time I look for something. But that discussion should not start here, but rather on the mailing list or an RFC. :)
