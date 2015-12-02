From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.psycopg2 build fails on Darwin
Date: Wed, 02 Dec 2015 13:05:45 +0000
Message-ID: <11394.c161285379@nixpkgs.nixlore.dev>
In-Reply-To: <11394@nixpkgs.nixlore.dev>
References: <11394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11394#issuecomment-161285379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psycopg/psycopg2/blob/4e92322d7498fec1d48411836aaa981e968cd7f5/setup.py#L363
seems to explicitly add `ssl` as a required library for the extension type when the system is Darwin.
