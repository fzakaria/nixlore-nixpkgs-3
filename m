From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbols to cpp template instantiation
Date: Tue, 25 Dec 2018 12:09:01 +0000
Message-ID: <28896.c449845242@nixpkgs.nixlore.dev>
In-Reply-To: <28896@nixpkgs.nixlore.dev>
References: <28896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28896#issuecomment-449845242
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nixpkgsRev = "c485a491dba401276b39c0d0a0380e834c8fca90"; the problem doesn't occur anymore.
The test still fails but it's because ${pkgs.binutils}/bin/readelf doesn't exist anymore.
I just checked the resulting object file manually via readelf.
