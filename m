From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 15:38:23 +0000
Message-ID: <18972.rc80504372@nixpkgs.nixlore.dev>
In-Reply-To: <18972.rc80420268@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.rc80420268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80504372
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,257 @@
> [...]
> +    <itemizedlist>
> +      <listitem><para>mention-bot usually notify github users based on the submitted changes, but it can happen that it miss some of the package maintainers.</para></listitem>
> +    </itemizedlist>
> +  </listitem>
> +  <listitem><para>Checking that the code contains no typos.</para></listitem>
> +  <listitem><para>Building the package locally.</para>
> +    <itemizedlist>
> +      <listitem><para>Pull-requests are often targetted to the master or staging branch so building the pull-request locally as it is submitted can trigger a large amount of source builds.</para>

Thanks! fixed.
