From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages.nix: cleanup, remove `res.` (next stage super)
Date: Thu, 21 Feb 2019 17:26:51 +0000
Message-ID: <56119.c466089252@nixpkgs.nixlore.dev>
In-Reply-To: <56119@nixpkgs.nixlore.dev>
References: <56119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56119#issuecomment-466089252
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst's hack is cute, but if not the `-real` suffix then I vote for pure `callPackage` solution. Anything that is duplicated just needs to be moved to the package expression itself anyway.
