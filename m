From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Docs: Add chapter on Profiles
Date: Tue, 06 Nov 2018 15:29:27 +0000
Message-ID: <49821.rc231168422@nixpkgs.nixlore.dev>
In-Reply-To: <49821.patch.dbd1a5f21618@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev> <49821.patch.dbd1a5f21618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821#discussion_r231168422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/docker-container.xml b/nixos/doc/manual/configuration/profiles/docker-container.xml
> @@ -0,0 +1,15 @@
> [...]
> +         version="5.0"
> +         xml:id="sec-profile-docker-container">
> + <title>Docker Container</title>
> + <para>
> +  This is the profile from which the Docker images are generated. It prepares a
> +  working system by importing the <link linkend="sec-profile-minimal">Minimal</link> and
> +  <link linkend="sec-profile-clone-config">Clone Config</link> profiles, and setting appropiate
> +  configutation options that are useful inside a container context, like

```suggestion
  configuration options that are useful inside a container context, like
```
