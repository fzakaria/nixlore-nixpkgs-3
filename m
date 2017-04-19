From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: fix preFixup failing
Date: Wed, 19 Apr 2017 10:08:03 +0000
Message-ID: <24942.c295200409@nixpkgs.nixlore.dev>
In-Reply-To: <24942@nixpkgs.nixlore.dev>
References: <24942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24942#issuecomment-295200409
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also use `subPackages` to include only `main` packages, eg. https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/servers/monitoring/bosun/default.nix#L14
What's you use case?
