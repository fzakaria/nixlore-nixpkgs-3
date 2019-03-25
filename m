From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 21:46:54 +0000
Message-ID: <57611.rc268865785@nixpkgs.nixlore.dev>
In-Reply-To: <57611.rc268840755@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.rc268840755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268865785
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -354,23 +354,22 @@ Additional information.
> [...]
> +    <literal>wip</literal> option or specifying a github pull request number.
>     </para>
> 
>     <para>
> -     review changes from pull request number 12345:
> -     <screen>nix-shell -p nix-review --run "nix-review pr 12345"</screen>
> +    review changes from pull request number 12345:
> +<screen>nix-shell -p nix-review --run "nix-review pr 12345"</screen>

That is the autoformatter.
