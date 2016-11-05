From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve memory consumption of overriding functions
Date: Sat, 05 Nov 2016 19:43:07 +0000
Message-ID: <19815.c258635977@nixpkgs.nixlore.dev>
In-Reply-To: <19815@nixpkgs.nixlore.dev>
References: <19815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19815#issuecomment-258635977
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `//` doesn't support referencing to super attributes, so `overrideAttrs` would be still useful.
