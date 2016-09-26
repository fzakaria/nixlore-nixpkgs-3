From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 10:36:53 +0000
Message-ID: <18972.rc80448714@nixpkgs.nixlore.dev>
In-Reply-To: <18972.rc80448493@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.rc80448493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80448714
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,257 @@
> [...]
> +
> +</section>
> +
> +<section><title>Merging pull-requests</title>
> +
> +<para>It is possible for community members that have enough knowledge and experience on a special topic to contribute by merging pull requests.</para>
> +
> +<para>TODO: add the procedure to request merging rights.</para>

And the reverse, when should you lose your commit rights?

Right now the set of committers doesn't reflect the set of active contributors. If it's easy enough to gain commit right then we could also prune contributors with >3 months of inactivity.
