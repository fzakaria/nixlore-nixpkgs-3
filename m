From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man pages no longer available
Date: Thu, 28 Jul 2016 13:00:49 +0000
Message-ID: <15392.c235887356@nixpkgs.nixlore.dev>
In-Reply-To: <15392@nixpkgs.nixlore.dev>
References: <15392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15392#issuecomment-235887356
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just confirming. The comment says that man 3 and man 2 are kept in docdev. But the expressions seems to only move man 2:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/documentation/man-pages/default.nix#L12-L17
