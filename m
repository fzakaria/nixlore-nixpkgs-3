From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ruby updates
Date: Sun, 06 Dec 2015 13:09:32 +0000
Message-ID: <11347.c162314581@nixpkgs.nixlore.dev>
In-Reply-To: <11347@nixpkgs.nixlore.dev>
References: <11347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11347#issuecomment-162314581
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm still fails to evaluate (https://travis-ci.org/NixOS/nixpkgs/builds/95170411) i think problem in case patchlevel is 0 it should not include any patches from patchsets.nix
