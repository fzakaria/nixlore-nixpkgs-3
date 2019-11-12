From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update contributors documentation for nix-review
Date: Tue, 12 Nov 2019 15:33:55 +0000
Message-ID: <73217.rc345276054@nixpkgs.nixlore.dev>
In-Reply-To: <73217.rc345102412@nixpkgs.nixlore.dev>
References: <73217@nixpkgs.nixlore.dev> <73217.rc345102412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73217#discussion_r345276054
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
> @@ -305,6 +305,11 @@ Additional information.
>      review uncommitted changes:
>  <screen>nix-shell -p nix-review --run "nix-review wip"</screen>
>     </para>
> +
> +   <para>
> +    review changes from last commit:
> +<screen>nix-shell -p nix-review --run "nix-review rev HEAD"</screen>

> Then for all three list items:

Applied in commit https://github.com/NixOS/nixpkgs/pull/73217/commits/e4c26a9a205df348b969e97c1c7db873be51dfcf
