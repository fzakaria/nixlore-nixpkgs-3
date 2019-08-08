From: "JosephSalisbury" <JosephSalisbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsctl: init at 0.15.4
Date: Thu, 08 Aug 2019 16:47:03 +0000
Message-ID: <63960.rc312137015@nixpkgs.nixlore.dev>
In-Reply-To: <63960.rc308070792@nixpkgs.nixlore.dev>
References: <63960@nixpkgs.nixlore.dev> <63960.rc308070792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63960#discussion_r312137015
X-GitHub-Login: JosephSalisbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  name = "${pname}-${version}";
> +  version = "0.15.1";
> +
> +  goPackagePath = "github.com/giantswarm/gsctl";
> +
> +  src = fetchFromGitHub {
> +    owner = "giantswarm";
> +    repo = "${pname}";

Done
