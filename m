From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Docs: Add chapter on Profiles
Date: Tue, 06 Nov 2018 22:03:42 +0000
Message-ID: <49821.rc231310585@nixpkgs.nixlore.dev>
In-Reply-To: <49821.patch.bac872592c67@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev> <49821.patch.bac872592c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821#discussion_r231310585
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/clone-config.xml b/nixos/doc/manual/configuration/profiles/clone-config.xml
> @@ -0,0 +1,14 @@
> [...]
> +         version="5.0"
> +         xml:id="sec-profile-clone-config">
> + <title>Clone Config</title>
> + <para>
> +  This profile is used in installer images.
> +  It provides an editable configuration.nix that imports all the modules that
> +  were also used when creating the image in the first place.
> +  As a result it allow users to edit and rebuild the live-system.

I made a typo:

```suggestion
  As a result it allows users to edit and rebuild the live-system.
```
