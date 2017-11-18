From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: Build from source
Date: Sat, 18 Nov 2017 01:27:23 +0000
Message-ID: <27573.c345407397@nixpkgs.nixlore.dev>
In-Reply-To: <27573@nixpkgs.nixlore.dev>
References: <27573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27573#issuecomment-345407397
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package no longer builds because Iosevka requires nodejs-8_x, but node2nix doesn't support it.
