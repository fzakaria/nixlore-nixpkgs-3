From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 11:01:07 +0000
Message-ID: <16654.rc101009037@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101009037
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -17,6 +17,13 @@ has the following highlights: </para>
>    </listitem>
> 
>    <listitem>
> +    <para>Setting capabilities on programs is now supported with a
> +    <literal>setcap-wrapper</literal> functionality. This

This is a bit confusing because there is no `setcap-wrapper` anymore. Probably better to say "the setuid wrapper now also supports setting capabilities".
