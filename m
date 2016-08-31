From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[WIP]_Replace_npm2nix_generated_package_set_by_?= =?utf-8?q?a_node2nix_generated_package=E2=80=A6?=
Date: Wed, 31 Aug 2016 19:15:18 +0000
Message-ID: <18151.c243870234@nixpkgs.nixlore.dev>
In-Reply-To: <18151@nixpkgs.nixlore.dev>
References: <18151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18151#issuecomment-243870234
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg Continuing previous discussion, my concern is for things like #17213 which are _not_ development projects, but applications which it is desirable to have available in nixpkgs, as users may not be developers at all. This goes double for services, where packages need to be referenced from a NixOS module. As it stands, it looks like even with the new infrastructure that PR will continue to languish because nobody wants to grow nixpkgs that much just for one package...
