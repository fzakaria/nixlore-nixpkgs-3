From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Tue, 16 Aug 2022 07:02:46 +0000
Message-ID: <14671.c1216229049@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1216229049
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone was getting some errors when building after updating their nixos-unstable commit, the fix for me was to replace `buildGoModule` with `buildGo117Module` - helpfully highlighted in [this post](https://discourse.nixos.org/t/unable-to-build-caddy-with-custom-modules/19125/4).
