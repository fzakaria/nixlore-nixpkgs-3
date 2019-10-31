From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 0.5.0 -> 1.0.0
Date: Thu, 31 Oct 2019 15:37:44 +0000
Message-ID: <72315.rc341211407@nixpkgs.nixlore.dev>
In-Reply-To: <72315.rc341095286@nixpkgs.nixlore.dev>
References: <72315@nixpkgs.nixlore.dev> <72315.rc341095286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72315#discussion_r341211407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -55,6 +57,9 @@ stdenv.mkDerivation rec {
>        compatibility.
>      '';
>      homepage = "https://github.com/microsoft/onnxruntime";
> +    changelog = "https://github.com/microsoft/onnxruntime/releases";

but this is the meta section for for the whole package, wouldn't make sense to be pointing to latest so I don't have to bump it every release?
