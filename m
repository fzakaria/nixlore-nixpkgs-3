From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Sat, 01 Oct 2016 10:04:42 +0000
Message-ID: <18972.rc81447560@nixpkgs.nixlore.dev>
In-Reply-To: <18972.rc81446717@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.rc81446717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r81447560
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,286 @@
> [...]
> +  <listitem><para>Building the package locally.</para>
> +    <itemizedlist>
> +      <listitem><para>Pull-requests are often targeted to the master or staging branch so building the pull-request locally as it is submitted can trigger a large amount of source builds.</para>
> +        <para>It is possible to rebase the changes on nixos-unstable or nixpkgs-unstable for easier review by running the following commands from a nixpkgs clone.
> +<screen>
> +$ git remote add channels https://github.com/NixOS/nixpkgs-channels.git <co xml:id='reviewing-rebase-1' />
> +$ git fetch channels nixos-unstable <co xml:id='reviewing-rebase-2' />
> +$ git fetch origin pull/PRNUMBER/head:PRNUMBER <co xml:id='reviewing-rebase-3' />

Thanks, done. My git skills are not so good, but I think the previous command was missing the base brach so I added it. Please let me know if it is not needed or there is some better way to do it.
