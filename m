From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Sat, 16 Mar 2019 15:07:12 +0000
Message-ID: <57554.rc266204159@nixpkgs.nixlore.dev>
In-Reply-To: <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266204159
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -654,6 +654,68 @@ overrides = self: super: rec {
> [...]
> +  <title>Firefox</title>
> +
> +  <section xml:id="sec-firefox-config">
> +   <title>Configuring the Firefox Wrapper</title>
> +
> +   <para>
> +    The firefox (wrapper) package can be configured through several mechanisms.
> +    The older

I don't think the old/new wording fits here. It suggests that the "new" method is a replacement for the old one, which it is not.
