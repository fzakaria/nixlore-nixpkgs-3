From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc/releases: update the docs as promised
Date: Thu, 30 Apr 2020 00:43:52 +0000
Message-ID: <86368.rc417693378@nixpkgs.nixlore.dev>
In-Reply-To: <86368.patch.366fe0b700cd@nixpkgs.nixlore.dev>
References: <86368@nixpkgs.nixlore.dev> <86368.patch.366fe0b700cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86368#discussion_r417693378
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -180,76 +192,140 @@
> [...]
> +      Tag the final release
>       </para>
>      </listitem>
> +   </orderedlist>
> +
> +<programlisting>
> +# git tag --annotate --message="Release 19.09" 19.09
> +# git push upstream 19.09

Same as above.
