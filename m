From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: Allow customization of UPower.conf
Date: Tue, 03 Dec 2019 17:43:44 +0000
Message-ID: <73968.rc353326678@nixpkgs.nixlore.dev>
In-Reply-To: <73968.patch.aecfea098e17@nixpkgs.nixlore.dev>
References: <73968@nixpkgs.nixlore.dev> <73968.patch.aecfea098e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73968#discussion_r353326678
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -77,6 +77,12 @@
>      be set if the hostname of the node should be non default.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +    UPower's configuration is now managed by NixOS and can be customized
> +    via <literal>services.upower.*</literal>.

```suggestion
    via <option>services.upower</option>.
```
