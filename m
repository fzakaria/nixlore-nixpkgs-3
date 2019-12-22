From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] restya-board: 0.6 -> 0.6.7
Date: Sun, 22 Dec 2019 15:13:43 +0000
Message-ID: <74888.rc360711504@nixpkgs.nixlore.dev>
In-Reply-To: <74888.patch.01d32e2b3b67@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev> <74888.patch.01d32e2b3b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888#discussion_r360711504
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -236,6 +236,16 @@
> [...]
> +     Restya-Board has been upgraded from 6.0 to 6.7, improving security and
> +     adding features but with potential incompatibilities.
> +    </para>
> +    <para>
> +     Please note: When upgrading this software, you have to run the database
> +     migration scripts manually. You can find them in the source repository
> +     under /sql.
> +   </listitem>

```suggestion
    </para>
   </listitem>
```
