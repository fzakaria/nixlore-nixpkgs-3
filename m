From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Tue, 29 Aug 2017 13:52:52 +0000
Message-ID: <28589.rc135795204@nixpkgs.nixlore.dev>
In-Reply-To: <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135795204
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -224,6 +224,134 @@ Additional information.
> [...]
> +    </para>
> +    <para>
> +      review uncommitted changes:
> +      <screen>nix-shell -p nox --run nox-review wip</screen>
> +    </para>
> +    <para>
> +      review changes from pull request number 12345:
> +      <screen>nix-shell -p nox --run nox-review 12345</screen>

Missing the command `pr`, should be: `nox-review pr 12345`
