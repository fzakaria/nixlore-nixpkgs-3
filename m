From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS Manual: document assertions and warnings
Date: Sun, 10 Sep 2017 14:56:55 +0000
Message-ID: <29206.rc137951513@nixpkgs.nixlore.dev>
In-Reply-To: <29206.patch.d18081e2e921@nixpkgs.nixlore.dev>
References: <29206@nixpkgs.nixlore.dev> <29206.patch.d18081e2e921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29206#discussion_r137951513
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/assertions.xml b/nixos/doc/manual/development/assertions.xml
> @@ -0,0 +1,81 @@
> [...]
> +<programlisting>
> +<![CDATA[
> +{
> +  config.warnings = [
> +        "Importing <nixpkgs/nixos/modules/programs/virtualbox.nix> is "
> +      + "deprecated, please use `virtualisation.virtualbox.host.enable = true' "
> +      + "instead." ];
> +  config.virtualisation.virtualbox.host.enable = true;

Even though this is example is very concise, having the same structure here as below for assertions would be more clearer I think.
