From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Docs: Add chapter on Profiles
Date: Tue, 06 Nov 2018 15:40:04 +0000
Message-ID: <49821.rc231172896@nixpkgs.nixlore.dev>
In-Reply-To: <49821.patch.6be1696c804d@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev> <49821.patch.6be1696c804d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821#discussion_r231172896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/demo.xml b/nixos/doc/manual/configuration/profiles/demo.xml
> @@ -0,0 +1,13 @@
> [...]
> +<section xmlns="http://docbook.org/ns/docbook"
> +         xmlns:xlink="http://www.w3.org/1999/xlink"
> +         xmlns:xi="http://www.w3.org/2001/XInclude"
> +         version="5.0"
> +         xml:id="sec-profile-demo">
> + <title>Demo</title>
> + <para>
> +  This profile just enables a "demo" user, with password "demo", uid 1000, wheel

```suggestion
  This profile just enables a <systemitem class="username">demo</systemitem> user, with password <literal>demo</literal>, uid <literal>1000</literal>, <systemitem class="groupname">wheel</systemitem>
```
