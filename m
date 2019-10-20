From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-notes 19.09: removal of non-LTS kernel attrs
Date: Sun, 20 Oct 2019 04:30:40 +0000
Message-ID: <71397.rc336762697@nixpkgs.nixlore.dev>
In-Reply-To: <71397.patch.a64b8c3c191a@nixpkgs.nixlore.dev>
References: <71397@nixpkgs.nixlore.dev> <71397.patch.a64b8c3c191a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71397#discussion_r336762697
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -563,6 +563,15 @@
> [...]
>     </listitem>
> +   <listitem>
> +     <para>
> +       <literal>linux_5_1</literal>, <literal>linux_5_2</literal> and <literal>linux_5_3</literal> package
> +       attributes have been removed to discourage dependence on specific non-LTS kernel versions in stable
> +       NixOS releases. Please use an LTS kernel package, <literal>linux_latest</literal> or
> +       <literal>linux_testing</literal>. For more details see
> +       <link xlink:href="https://github.com/NixOS/nixpkgs/pull/70202">PR #70202</link>

Umm, I really don't feel so great about linking PR's in the release notes for context. Can whatever context that could be added be explained here?
