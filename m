From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Thu, 22 Oct 2015 22:23:03 +0000
Message-ID: <10514.c150372501@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-150372501
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aborsu about the freezing thingie .. make sure that it is not freezing at this point: https://github.com/aborsu/nixpkgs/blob/owncloud-latest/nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L576

this line "should" do the database migration but I think this is also the likely suspect for freezing
