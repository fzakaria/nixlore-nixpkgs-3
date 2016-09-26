From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 10:25:57 +0000
Message-ID: <18972.rc80447120@nixpkgs.nixlore.dev>
In-Reply-To: <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80447120
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,257 @@
> [...]
> +      <listitem><para><literal>8.has: package (update)</literal> and any topic label that fit the updated package.</para></listitem>
> +    </itemizedlist>
> +  </listitem>
> +  <listitem><para>Checking that the package versioning is fitting the guidelines.</para></listitem>
> +  <listitem><para>Checking that the commit text is fitting the guidelines.</para></listitem>
> +  <listitem><para>Checking that the package maintainers are notified.</para>
> +    <itemizedlist>
> +      <listitem><para>mention-bot usually notify github users based on the submitted changes, but it can happen that it miss some of the package maintainers.</para></listitem>

s/miss/misses/
