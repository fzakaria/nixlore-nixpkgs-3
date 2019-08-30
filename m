From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig-penultimate: disable by default
Date: Fri, 30 Aug 2019 19:54:17 +0000
Message-ID: <67529.rc319655285@nixpkgs.nixlore.dev>
In-Reply-To: <67529.patch.0d220e4ed623@nixpkgs.nixlore.dev>
References: <67529@nixpkgs.nixlore.dev> <67529.patch.0d220e4ed623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67529#discussion_r319655285
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -527,6 +527,12 @@
>       features.
>     </para>
>    </listitem>
> +  <listitem>
> +   <para>
> +     We no longer ship the custom font rendering settings from <option>fonts.fontconfig.penultimate.enable</option>.

Could we tweak the wording here?
```suggestion
     We no longer enable custom font rendering settings with <option>fonts.fontconfig.penultimate.enable</option> by default.
```
This doesn't seem to remove support entirely, only to change the default.
