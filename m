From: "vaartis" <vaartis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Thu, 15 Jun 2017 18:45:55 +0000
Message-ID: <26546.c308833001@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308833001
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `nixos-rebuild -I nixpgs=/home/vaartis/Code/nixpkgs/ test` is working.. It just seems like it ignores the path and uses the system one
```
error: getting status of ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/web-servers/apache-httpd/bugzilla.nix’: No such file or director
```
So, it doesn't use my path, despite apache and bugzilla being there
