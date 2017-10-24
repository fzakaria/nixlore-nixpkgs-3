From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awesomebump: 4.0 -> 5.1
Date: Tue, 24 Oct 2017 10:31:13 +0000
Message-ID: <30728.rc146517615@nixpkgs.nixlore.dev>
In-Reply-To: <30728.patch.f6f0b7ac5d10@nixpkgs.nixlore.dev>
References: <30728@nixpkgs.nixlore.dev> <30728.patch.f6f0b7ac5d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30728#discussion_r146517615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -1,36 +1,49 @@
> [...]
> +let
> +  version = "5.1";
> +
> +  src = fetchgit {
> +    url = "https://github.com/kmkolasinski/AwesomeBump.git";
> +    rev = "Winx32v${version}";
> +    sha256 = "1c8b9jki0v8kzkvsvyv7q1w3s7j40br6ph15hh2xi0a1mpwckq56";
> +    fetchSubmodules = true;

By using the submodule `qtnproperty` should be in sync with `AwesomeBump`.
