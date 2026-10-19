From: "wangl-cc" <wangl-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 19 Oct 2026 10:23:21 +0000
Message-ID: <575756.rc4312704034@nixpkgs.nixlore.dev>
In-Reply-To: <575756.rc4310040684@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev> <575756.rc4310040684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#discussion_r4312704034
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019102321.0DtO9t0VHzwlTQSl6K4r6WaVEgLSohB2VCnIOj0sgIE@z>

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
> @@ -16,14 +16,14 @@ let
> [...]
>    src = fetchFromGitHub {
> -    owner = "MaaAssistantArknights";
> +    owner = "MaaXYZ";
>      repo = "FastDeploy";
> -    # follows but not fully follows https://github.com/MaaAssistantArknights/MaaDeps/blob/master/vcpkg-overlay/ports/maa-fastdeploy/portfile.cmake#L4
> -    rev = "0db6000aaac250824266ac37451f43ce272d80a3";
> -    hash = "sha256-5TItnPDc5WShpZAgBYeqgI9KKkk3qw/M8HPMlq/H4BM=";
> +    # Match MaaDeps v2.14.1, used by MAA 6.20.0.

I have added some URLs to related files, which should be helpful.
