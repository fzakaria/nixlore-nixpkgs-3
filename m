From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] crystal: change all crystal programs to use buildCrystalPackage and update pkgs
Date: Fri, 17 Apr 2020 16:17:43 +0000
Message-ID: <83054.c615336581@nixpkgs.nixlore.dev>
In-Reply-To: <83054@nixpkgs.nixlore.dev>
References: <83054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83054#issuecomment-615336581
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shards now depend on `buildCrystalPackage` to build, since they have introduced a shard as a dependency... so now we get infinite recursion with this.
