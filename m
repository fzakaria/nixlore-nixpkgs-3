From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linode Longview package and module
Date: Mon, 09 Nov 2015 18:01:04 +0000
Message-ID: <10773.c155141129@nixpkgs.nixlore.dev>
In-Reply-To: <10773@nixpkgs.nixlore.dev>
References: <10773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10773#issuecomment-155141129
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl `environment.etc` are symlinked to `/nix/store` so they are not writable. You have to expose configuration files through `options` to be settable in `configuration.nix`
