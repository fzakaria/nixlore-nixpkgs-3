From: "roelvandijk" <roelvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.4.1 -> 6.6.0
Date: Fri, 02 Mar 2018 13:46:37 +0000
Message-ID: <36211.c369924655@nixpkgs.nixlore.dev>
In-Reply-To: <36211@nixpkgs.nixlore.dev>
References: <36211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36211#issuecomment-369924655
X-GitHub-Login: roelvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also update https://github.com/Mic92/nixpkgs/blob/master/pkgs/development/libraries/mlt/qt-5.nix to mtl-6.6.0. This is what causes the failure in #36170.
