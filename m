From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Breaking change release note for bintools-wrapper
Date: Sat, 30 Dec 2017 02:33:12 +0000
Message-ID: <33196.rc159115350@nixpkgs.nixlore.dev>
In-Reply-To: <33196.rc159115333@nixpkgs.nixlore.dev>
References: <33196@nixpkgs.nixlore.dev> <33196.rc159115333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33196#discussion_r159115350
X-GitHub-Login: Ericson2314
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

Motivation: For another different one, I want to hyperlink a nixpkgs manual section, which is only readily done from within the nixpkgs manual.
