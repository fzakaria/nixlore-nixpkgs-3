From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for building on Mac OS X 10.10 (Yosemite)
Date: Thu, 08 Jan 2015 21:16:27 +0000
Message-ID: <5648.c69250630@nixpkgs.nixlore.dev>
In-Reply-To: <5648@nixpkgs.nixlore.dev>
References: <5648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5648#issuecomment-69250630
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley I think we can drop the patches to `firefox`, `thunderbird`, and `gcc`, as none of them should be building on darwin in the first place.
