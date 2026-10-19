From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 19 Oct 2026 03:17:49 +0000
Message-ID: <575756.rc4310040684@nixpkgs.nixlore.dev>
In-Reply-To: <575756.patch.6338476db427@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev> <575756.patch.6338476db427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#discussion_r4310040684
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019031749.IgkiG4tPYRCTQNLNBCNxv12_cuxJ5ja9z11yq6u9T78@z>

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

comment should tell us where to find the match version when updating
