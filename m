From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: automatically generate modules documentation
Date: Mon, 01 Aug 2016 10:18:50 +0000
Message-ID: <15025.c236543515@nixpkgs.nixlore.dev>
In-Reply-To: <15025@nixpkgs.nixlore.dev>
References: <15025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15025#issuecomment-236543515
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update: 
- rebased on master due to a conflict with nixos-manual module
- fixed a syntax error in wpa_supplicant module that was breaking manual generation

For the record, a side effect of this PR is to facilitate the ownership declaration of modules by moving `meta.maintainers` at top level. (no need for `mkMerge` anymore)
