From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: name interpolation don't work in emscripten-packages.nix
Date: Thu, 07 Nov 2019 16:11:25 +0000
Message-ID: <72907.c551147875@nixpkgs.nixlore.dev>
In-Reply-To: <72907@nixpkgs.nixlore.dev>
References: <72907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72907#issuecomment-551147875
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is actually that the variable `name` is used later.

https://github.com/NixOS/nixpkgs/pull/72922#discussion_r343341138
