From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc : improved and cleanup of submitting-changes
Date: Wed, 02 Oct 2019 08:31:24 +0000
Message-ID: <70208.rc330427526@nixpkgs.nixlore.dev>
In-Reply-To: <70208.rc330402622@nixpkgs.nixlore.dev>
References: <70208@nixpkgs.nixlore.dev> <70208.rc330402622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70208#discussion_r330427526
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -194,36 +187,17 @@ Additional information.
> [...]
> +   <listitem>
> +    <para>
> +     Follow <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes">the contribution guidelines</link>.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +     Notify maintainers of the package. For example add to the message: <command>cc @jagajaga @domenkozar</command>.

Asked in nixos/rfcs#39 — it looks like vast majority of maintainers are currently indeed organisation members (via readonly maintainers team) and can be review-requested. If every maintainer has already been invited, we could drop the cc line in template too, I guess.
