From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add vulkanSupport option
Date: Tue, 24 Apr 2018 12:43:38 +0000
Message-ID: <39404.c383916233@nixpkgs.nixlore.dev>
In-Reply-To: <39404@nixpkgs.nixlore.dev>
References: <39404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39404#issuecomment-383916233
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to add `vulkanSupport = true;` to `full` and maybe even `base` wine packages in `pkgs/top-level/all-packages.nix`.
