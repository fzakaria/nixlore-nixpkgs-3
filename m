From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vagrant_libvirt: init at 1.9.5
Date: Sat, 03 Jun 2017 18:37:50 +0000
Message-ID: <26202.c305993524@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202#issuecomment-305993524
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need an override for the `ruby-libvirt` gem in `nixpkgs/pkgs/development/ruby-modules/gem-config/default.nix` and add `libvirt` as `buildInput` so it can be used to build the gem.
