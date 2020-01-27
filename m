From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/auto: remove
Date: Mon, 27 Jan 2020 01:29:11 +0000
Message-ID: <78583.rc371044192@nixpkgs.nixlore.dev>
In-Reply-To: <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
References: <78583@nixpkgs.nixlore.dev> <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78583#discussion_r371044192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -445,6 +445,39 @@ users.users.me =
> [...]
>      </itemizedlist>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The <option>services.xserver.displayManager.auto</option> module has been removed.
> +     It was only intended for use in internal NixOS tests, and gave the false impression
> +     of it being a special display-manager when it's actually LightDM.
> +     Please use the <option>services.xserver.displayManager.lightdm.autoLogin</option> options instead,

```suggestion
     Please use the <xref linkend="opt-services.xserver.displayManager.lightdm.autoLogin"/> options instead,
```
