From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-storage-azcopy: v10.3.2 -> v10.3.4
Date: Tue, 18 Feb 2020 05:56:39 +0000
Message-ID: <80409.rc380467005@nixpkgs.nixlore.dev>
In-Reply-To: <80409.patch.272b96ce99c4@nixpkgs.nixlore.dev>
References: <80409@nixpkgs.nixlore.dev> <80409.patch.272b96ce99c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80409#discussion_r380467005
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "10.3.4";
>  
>    src = fetchFromGitHub {
>      owner = "Azure";
>      repo = "azure-storage-azcopy";
> -    rev = "v${version}";
> -    sha256 = "0n4yns81kwwx725smsgqg8hc693ygqlzrgkqdrhrfszkpm205479";
> +    rev = version;

https://github.com/Azure/azure-storage-azcopy/issues/868
