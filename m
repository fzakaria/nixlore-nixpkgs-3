From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura suite: 4.3.0 -> 4.4.0
Date: Sat, 07 Dec 2019 10:00:22 +0000
Message-ID: <75130.c562835810@nixpkgs.nixlore.dev>
In-Reply-To: <75130@nixpkgs.nixlore.dev>
References: <75130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75130#issuecomment-562835810
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it's weird, but the cura.materials hash doesn't change for me either (checked with nix-prefetch-url).

I've updated `curaPlugins.octoprint` to work with the new cura version: 6ddbf42beb2e0b018ecca1bc3b1579cb89d881fd
