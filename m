From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: loader: added generic config.boot.loader.timeout option
Date: Sat, 17 Jan 2015 14:28:07 +0000
Message-ID: <5772.c70368920@nixpkgs.nixlore.dev>
In-Reply-To: <5772@nixpkgs.nixlore.dev>
References: <5772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5772#issuecomment-70368920
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks ok to me. Unfortunately we cannot do deprecation using rename.nix because it doesn't support one option deprecating two. cc @edolstra
