From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: More flexible module, cleanups
Date: Fri, 12 Oct 2018 19:04:54 +0000
Message-ID: <45470.rc224887005@nixpkgs.nixlore.dev>
In-Reply-To: <45470@nixpkgs.nixlore.dev>
References: <45470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45470#discussion_r224887005
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -200,6 +200,14 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
>        from your config without any issues.
>      </para>
>     </listitem>
> +   <listitem>

Don't forget to move this to 19.03
