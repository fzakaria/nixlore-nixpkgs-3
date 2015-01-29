From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Some work on getting the ARM bootstrap tools working.
Date: Thu, 29 Jan 2015 18:36:23 +0000
Message-ID: <6042.c72078645@nixpkgs.nixlore.dev>
In-Reply-To: <6042@nixpkgs.nixlore.dev>
References: <6042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6042#issuecomment-72078645
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/make-bootstrap-tools-crosspi.nix... Could it be that you built the "build" attribute and not the "unpack" attribute? The latter seems to fixup the /nix/store/eeeeeee.... references.
