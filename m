From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 0.5.0 -> 1.0.0
Date: Thu, 31 Oct 2019 11:53:27 +0000
Message-ID: <72315.rc341095286@nixpkgs.nixlore.dev>
In-Reply-To: <72315.patch.36de3590e8f0@nixpkgs.nixlore.dev>
References: <72315@nixpkgs.nixlore.dev> <72315.patch.36de3590e8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72315#discussion_r341095286
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -55,6 +57,9 @@ stdenv.mkDerivation rec {
>        compatibility.
>      '';
>      homepage = "https://github.com/microsoft/onnxruntime";
> +    changelog = "https://github.com/microsoft/onnxruntime/releases";

let's refer to a specific changelog version:
```suggestion
    changelog = "https://github.com/microsoft/onnxruntime/releases/tag/v${version}";
```
