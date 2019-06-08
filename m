From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't set LD_LIBRARY_PATH for graphics drivers that don't need it.
Date: Sat, 08 Jun 2019 13:29:03 +0000
Message-ID: <61981.c500124271@nixpkgs.nixlore.dev>
In-Reply-To: <61981@nixpkgs.nixlore.dev>
References: <61981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61981#issuecomment-500124271
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change caused breakage of 32-bit apps due to incorrect patchelf-ing in nvidia-x11, will be fixed by https://github.com/NixOS/nixpkgs/pull/62859.
