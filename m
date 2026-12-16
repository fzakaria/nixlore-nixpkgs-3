From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.150.0 -> 1.151.0
Date: Wed, 16 Dec 2026 13:07:32 +0000
Message-ID: <603157.rc4946333809@nixpkgs.nixlore.dev>
In-Reply-To: <603157.patch.1da507fc51c1@nixpkgs.nixlore.dev>
References: <603157@nixpkgs.nixlore.dev> <603157.patch.1da507fc51c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603157#discussion_r4946333809
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216130732.CTsurliuavkzSo1mWhl8WpiKlGsiexAtvCc_kI64Udo@z>

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -26,32 +26,30 @@ let
> [...]
> -      aarch64-linux = "sha256-Wro8LRO+NwDwtp4zRo1jub6OzNHiO1t9TcsxYjibGFg=";
> -      aarch64-darwin = "sha256-MakN3v5oqV62Fkqm406fy/Vlyg/VAPkTX8hWKf8aijM=";
> -      armv7l-linux = "sha256-JEiDAL4bAFehxjGnOZHg2q3yqHKud/Xk3R2hJPzP62U=";
> -    }
> +      x86_64-linux = "sha256-zkYNI8HlVsnxQDDBn70FbKAiTxAowFuIM/zZkzRy6sI=";
> +      aarch64-linux = "sha256-5B9AaqcpSIIpTcGpHy5S+wiC5W9jKhLoxcZP4A7oz9o=";
> +      aarch64-darwin = "sha256-jJiVF6O0jo524nJlyCv+N7SBeRmqZ9YwOqWg51MaZiQ=";
> +      }

formatting issue,  please run `nix fmt`.
