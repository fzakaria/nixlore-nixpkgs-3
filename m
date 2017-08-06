From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document timezone changes in release notes
Date: Sun, 06 Aug 2017 00:37:41 +0000
Message-ID: <27954.rc131532139@nixpkgs.nixlore.dev>
In-Reply-To: <27954.rc131522459@nixpkgs.nixlore.dev>
References: <27954@nixpkgs.nixlore.dev> <27954.rc131522459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27954#discussion_r131532139
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -187,6 +187,17 @@ rmdir /var/lib/ipfs/.ipfs
>        have therefore been removed.
>      </para>
>    </listitem>
> +  <listitem>

The salient point that `null` now implies mutable timezone management? If so, maybe say only that. The remainder of the entry reads to me as basically saying that something *hasn't* changed (UTC being the default timezone).
