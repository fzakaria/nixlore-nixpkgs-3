From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sun, 17 Mar 2019 19:13:58 +0000
Message-ID: <57770.c473705372@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473705372
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/mesa/default.nix seems to have an option to pass the `vulkanDrivers` list which will build up the `icd` path.
