From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi not working
Date: Fri, 26 Aug 2022 15:24:33 +0000
Message-ID: <82506.c1228633437@nixpkgs.nixlore.dev>
In-Reply-To: <82506@nixpkgs.nixlore.dev>
References: <82506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82506#issuecomment-1228633437
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use home-manager, you can use [`programs.obs-studio.plugins`](https://nix-community.github.io/home-manager/options.html#opt-programs.obs-studio.plugins), to properly install plugins.
