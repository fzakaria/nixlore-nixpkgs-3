From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nauty: disable cpu feature detection
Date: Fri, 05 Apr 2019 09:46:40 +0000
Message-ID: <58961.c480215600@nixpkgs.nixlore.dev>
In-Reply-To: <58961@nixpkgs.nixlore.dev>
References: <58961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58961#issuecomment-480215600
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wikipedia says that all AMD CPUs from the latest decade (2007 for first supporting CPUs) seems to support both `popcnt` and `clz`/`lzcnt`; Intel has started supporting `clz`/`lzcnt` only in 2013.
