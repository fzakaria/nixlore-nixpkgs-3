From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos docs: add release manager section
Date: Wed, 01 Nov 2017 08:42:41 +0000
Message-ID: <31064.rc148205817@nixpkgs.nixlore.dev>
In-Reply-To: <31064.patch.bb1b96373b00@nixpkgs.nixlore.dev>
References: <31064@nixpkgs.nixlore.dev> <31064.patch.bb1b96373b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31064#discussion_r148205817
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -203,6 +203,30 @@
> [...]
> +    introduced to their role, making it easier to pass on knowledge and
> +    experience.
> +  </para>
> +  <para>
> +    A release manager's role and responsibilities are:
> +  </para>
> +  <itemizedlist>
> +    <listitem><para>manage the release process</para></listitem>

I'm not a native speaker, but `a [...] manager [...] manages` is an awkward expression, right?
Instead I'd just suggest to "steal" the bullet points about responsibilities from @fpletz's slides (if he's fine with it :p): https://youtu.be/fdj9tzRaLn4?list=PLgknCdxP89ReQzhfKwMYjLdwWsc7us8ns&t=188 as they were a good summary :-)
