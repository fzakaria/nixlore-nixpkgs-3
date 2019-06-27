From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.12.3 -> 1.13.0
Date: Thu, 27 Jun 2019 22:27:14 +0000
Message-ID: <63830.c506533815@nixpkgs.nixlore.dev>
In-Reply-To: <63830@nixpkgs.nixlore.dev>
References: <63830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63830#issuecomment-506533815
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you have them in the store after executing `nix-prefetch-url`. Nix then only looks at the hash and gets a positive match. I does not try to re-download them.
