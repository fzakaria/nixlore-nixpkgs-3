From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove stdenv.isBSD
Date: Tue, 24 Feb 2015 15:47:29 +0000
Message-ID: <6528.c75781231@nixpkgs.nixlore.dev>
In-Reply-To: <6528@nixpkgs.nixlore.dev>
References: <6528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6528#issuecomment-75781231
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `isBSD` is probably not very useful. It might be useful if one day we support FreeBSD, NetBSD, OpenBSD, etc., although I don't know how similar they are nowadays.
