From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FME: New Package
Date: Sun, 24 Aug 2014 08:29:54 +0000
Message-ID: <3695.c53183836@nixpkgs.nixlore.dev>
In-Reply-To: <3695@nixpkgs.nixlore.dev>
References: <3695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3695#issuecomment-53183836
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In all-packages.nix, fix the path to the nix expression. In the nix expression, add "rec" to the attrset given to stdenv.mkDerivation, so that "version" can be resolved.
