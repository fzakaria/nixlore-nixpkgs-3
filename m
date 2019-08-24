From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Sat, 24 Aug 2019 12:21:18 +0000
Message-ID: <65706.c524546005@nixpkgs.nixlore.dev>
In-Reply-To: <65706@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#issuecomment-524546005
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Everything should be good to go now. The manual builds again with ` nix-build nixos/release.nix -A manual --arg supportedSystems '[ "x86_64-linux" ]'`. Thanks for taking the time out to review!

Merging now so we have some time before freeze to catch anything that might come up as a result of this.
