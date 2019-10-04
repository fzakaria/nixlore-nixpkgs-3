From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs-11_x: remove
Date: Fri, 04 Oct 2019 15:28:28 +0000
Message-ID: <70256.rc331560356@nixpkgs.nixlore.dev>
In-Reply-To: <70256.rc331406420@nixpkgs.nixlore.dev>
References: <70256@nixpkgs.nixlore.dev> <70256.rc331406420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70256#discussion_r331560356
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -519,6 +519,11 @@
>         Please use the fork <literal>cawbird</literal> instead which has been adapted to the API changes and is still maintained.
>       </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +      The <literal>nodejs-11_x</literal> package has been removed as it's EOLed by upstream.

@andir as we should backport this to 19.09, I guess it should be fine to keep this in the 19.09 release notes, right? (Just talked to @lheckemann about this in person, so unless there are any further objections, I guess it should be fine to merge :))
