From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 21:03:23 +0000
Message-ID: <53843.rc356275829@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356275829
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -55,6 +55,19 @@
>        and adding a <option>--all</option> option which prints all options and their values.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     <option>services.xserver.desktopManager.default</option> and <option>services.xserver.windowManager.default</option> were replaced by single <xref linkend="opt-services.xserver.displayManager.defaultSession"/> to improve support for upstream session files. If you used something like:

```diff
- were replaced by single
+ were replaced by a single <xref linkend="opt-services.xserver.displayManager.defaultSession"/> option
```
