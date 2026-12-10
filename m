From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.1
Date: Thu, 10 Dec 2026 12:37:22 +0000
Message-ID: <411219.rc4872392571@nixpkgs.nixlore.dev>
In-Reply-To: <411219@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#discussion_r4872392571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210123722.nHTyTgEqawBzGdaCHZzI505tO8MKBAwjHxOkDLoWN2c@z>

> diff --git a/pkgs/by-name/mo/mongoc_2/package.nix b/pkgs/by-name/mo/mongoc_2/package.nix

so we basically move this to pkgs/by-name/mo/mongoc/2.nix and add a top-level entry
