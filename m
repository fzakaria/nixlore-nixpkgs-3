From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: don't assume /bin/sh is bash
Date: Mon, 03 Mar 2014 15:27:31 +0000
Message-ID: <1870.c36520433@nixpkgs.nixlore.dev>
In-Reply-To: <1870@nixpkgs.nixlore.dev>
References: <1870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1870#issuecomment-36520433
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/usr/bin/env doesn't exist in NixOS chroots.
