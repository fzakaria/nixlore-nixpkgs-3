From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc : improved and cleanup of submitting-changes
Date: Wed, 02 Oct 2019 08:16:08 +0000
Message-ID: <70208.rc330421106@nixpkgs.nixlore.dev>
In-Reply-To: <70208.rc330402622@nixpkgs.nixlore.dev>
References: <70208@nixpkgs.nixlore.dev> <70208.rc330402622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70208#discussion_r330421106
X-GitHub-Login: mrVanDalo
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

Also the cc part is still in the template. I looked at some pull-requests and it seems that ofBorg adds reviewers, but not all maintainers.
