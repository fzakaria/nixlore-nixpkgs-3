From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 21:40:25 +0000
Message-ID: <18972.rc80579863@nixpkgs.nixlore.dev>
In-Reply-To: <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80579863
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,273 @@
> [...]
> +  <listitem><para>Add labels to the pull-request. (Requires commit rights)</para>
> +    <itemizedlist>
> +      <listitem><para><literal>8.has: package (update)</literal> and any topic label that fit the updated package.</para></listitem>
> +    </itemizedlist>
> +  </listitem>
> +  <listitem><para>Checking that the package versioning is fitting the guidelines.</para></listitem>
> +  <listitem><para>Checking that the commit text is fitting the guidelines.</para></listitem>
> +  <listitem><para>Checking that the package maintainers are notified.</para>

Nitpick: s/Checking/Ensure/

I say this because ensure implies fixing the problem. (Conforming rather then just noticing). For example asking the submitter to change the versions/commit message or notifying any missed maintainers.
