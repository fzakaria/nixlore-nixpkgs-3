From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] restya-board: 0.6 -> 0.6.7
Date: Sun, 22 Dec 2019 17:38:37 +0000
Message-ID: <74888.rc360719150@nixpkgs.nixlore.dev>
In-Reply-To: <74888.rc360711504@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev> <74888.rc360711504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888#discussion_r360719150
X-GitHub-Login: nek0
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

ok. sry. I added the misssing closing tag.
