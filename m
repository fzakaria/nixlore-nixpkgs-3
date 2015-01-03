From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tarball job broken
Date: Sat, 03 Jan 2015 20:37:18 +0000
Message-ID: <5559.c68608641@nixpkgs.nixlore.dev>
In-Reply-To: <5559@nixpkgs.nixlore.dev>
References: <5559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5559#issuecomment-68608641
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be `${stdenv.cc.gcc}` for linux
