From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGoModule: building Go binaries in two phases
Date: Thu, 14 Mar 2019 17:32:20 +0000
Message-ID: <57080.rc265685195@nixpkgs.nixlore.dev>
In-Reply-To: <57080.rc265675006@nixpkgs.nixlore.dev>
References: <57080@nixpkgs.nixlore.dev> <57080.rc265675006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080#discussion_r265685195
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -3,12 +3,107 @@
> [...]
> +    </listitem>
> +   </itemizedlist>
> +  </para>
> +
> +  <example xml:id='ex-buildGoModule'>
> +   <title>buildGoModule</title>
> +<programlisting>
> +pet = buildGoModule rec {

I've updated the function and fix gotools that got broken by this change. I'm rebasing and testing locally, will push in a second.
