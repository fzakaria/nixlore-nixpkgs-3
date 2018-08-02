From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: fix cross 'builds'
Date: Thu, 02 Aug 2018 18:28:59 +0000
Message-ID: <44349.r142920536@nixpkgs.nixlore.dev>
In-Reply-To: <44349@nixpkgs.nixlore.dev>
References: <44349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44349#pullrequestreview-142920536
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks okay. This is actually something where we could make it a fixed output so that it is the same for all versions. There is no real cross compilation going on here.

See https://nixos.org/nix/manual/#sec-advanced-attributes and outputHash, outputHashAlgo, outputHashMode.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
