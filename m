From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Fri, 13 Mar 2020 21:10:30 +0000
Message-ID: <80447.rc392479048@nixpkgs.nixlore.dev>
In-Reply-To: <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r392479048
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -720,6 +720,66 @@ auth required pam_succeed_if.so uid >= 1000 quiet
>       not <command>systemd-networkd</command>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The <package>matrix-synapse</package>-package has been updated to
> +     <link xlink:href="https://github.com/matrix-org/synapse/releases/tag/v1.11.1">v1.11.1</link>.
> +     Due to <link xlink:href="https://github.com/matrix-org/synapse/releases/tag/v1.10.0rc1">stricter requirements </link>

```suggestion
     Due to <link xlink:href="https://github.com/matrix-org/synapse/releases/tag/v1.10.0rc1">stricter requirements</link>
```
