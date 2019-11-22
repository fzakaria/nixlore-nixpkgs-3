From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs service: Do not assume fuse is installed
Date: Fri, 22 Nov 2019 19:49:22 +0000
Message-ID: <73930.c557669754@nixpkgs.nixlore.dev>
In-Reply-To: <73930@nixpkgs.nixlore.dev>
References: <73930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73930#issuecomment-557669754
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it's perfectly fine to assume this in NixOS because the following configuration will be applied on every system using NixOS
* https://github.com/NixOS/nixpkgs/blob/c81e4f10c2fb8d63a0694a5c5661ed9ade050990/nixos/modules/security/wrappers/default.nix#L159
