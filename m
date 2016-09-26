From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 10:19:44 +0000
Message-ID: <18972.rc80446229@nixpkgs.nixlore.dev>
In-Reply-To: <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80446229
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,257 @@
> [...]
> +
> +<para>A package update is the most trivial and common type of pull-request. These pull-requests mainly consist in updating the version part of the package name and the source hash.</para>
> +<para>It can happen that non trivial updates include patches or more complex changes.</para>
> +
> +<para>Reviewing process:</para>
> +
> +<itemizedlist>
> +  <listitem><para>Add labels to the pull-request.</para>

This is only possible if you have commit rights
