From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vulkan utilities version bump
Date: Thu, 21 Feb 2019 18:37:01 +0000
Message-ID: <56140.rc259060603@nixpkgs.nixlore.dev>
In-Reply-To: <56140.patch.e8935a69e162@nixpkgs.nixlore.dev>
References: <56140@nixpkgs.nixlore.dev> <56140.patch.e8935a69e162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56140#discussion_r259060603
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-headers/default.nix b/pkgs/development/libraries/vulkan-headers/default.nix
> @@ -1,15 +1,15 @@
> [...]
>    buildInputs = [ cmake ];
>  
>    src = fetchFromGitHub {
>      owner = "KhronosGroup";
>      repo = "Vulkan-Headers";
> -    rev = "2fd5a24ec4a6df303b2155b3f85b6b8c1d56f6c0";
> -    sha256 = "0cj4bd396qddh3nxvr7grnpfz89g3sbvm21cx4k3ga52sp1rslpb";
> +    rev = "8e2c4cd554b644592a6d904f2c8000ebbd4aa77f";

There is a git tag for that release.
