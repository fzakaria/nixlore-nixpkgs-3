From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Sat, 16 Mar 2019 14:55:58 +0000
Message-ID: <57554.rc266203811@nixpkgs.nixlore.dev>
In-Reply-To: <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266203811
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -654,6 +654,68 @@ overrides = self: super: rec {
> [...]
> +   <title>Configuring the Firefox Wrapper</title>
> +
> +   <para>
> +    The firefox (wrapper) package can be configured through several mechanisms.
> +    The older
> +    <link xlink:href="https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig">
> +    AutoConfig </link> method, and the more recent
> +    <link xlink:href="https://github.com/mozilla/policy-templates/blob/master/README.md#extensions">

The hook to `#extensions` probably shouldn't be here, as the explanation is not extension-specific.
