From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.5-jupyter: Fix build issue #17902
Date: Sat, 27 Aug 2016 00:12:12 +0000
Message-ID: <18025.c242881710@nixpkgs.nixlore.dev>
In-Reply-To: <18025@nixpkgs.nixlore.dev>
References: <18025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18025#issuecomment-242881710
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes quite a few python3.5-dependee rebuilds, so hopefully it won't break anything.
To be consistent we should probably also apply the python3.5 patch to the other 3.x versions as well?
