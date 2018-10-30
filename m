From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.0.1 -> 5.1.0
Date: Tue, 30 Oct 2018 22:17:56 +0000
Message-ID: <49374.c434490509@nixpkgs.nixlore.dev>
In-Reply-To: <49374@nixpkgs.nixlore.dev>
References: <49374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49374#issuecomment-434490509
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, it looks like it should be now broken for AArch32 as --disable-thp was removed.

True. But we don't officially support aarch32 anyway.
