From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 21:06:53 +0000
Message-ID: <21243.rc96124613@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc93825665@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc93825665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124613
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +<para>Overlays are looked for in the following order, the first valid one is
> +considered, and all the rest are ignored:
> +
> +<orderedlist>
> +
> +  <listitem>
> +
> +    <para>As argument of the imported attribute set. When importing Nixpkgs,

grammar: `As an argument ...`
