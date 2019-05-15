From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 15 May 2019 13:02:41 +0000
Message-ID: <61321.rc284242797@nixpkgs.nixlore.dev>
In-Reply-To: <61321.patch.9077623324d9@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev> <61321.patch.9077623324d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#discussion_r284242797
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -153,7 +163,21 @@
> [...]
>      </itemizedlist>
> -   </listitem>
> -  </itemizedlist>
> +  </listitem>
> +  <listitem>
> +    <para>
> +      With the upgrade to systemd version 242 the <literal>systemd-timesync</literal>
> +      service is no longer using <literal>DyanmicUser=1</literal>. In order for the

```suggestion
      service is no longer using <literal>DynamicUser=yes</literal>. In order for the
```
