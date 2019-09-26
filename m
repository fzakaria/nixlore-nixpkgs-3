From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: enable static build
Date: Thu, 26 Sep 2019 09:58:57 +0000
Message-ID: <69483.c535432331@nixpkgs.nixlore.dev>
In-Reply-To: <69483@nixpkgs.nixlore.dev>
References: <69483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69483#issuecomment-535432331
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk I've `s/enableStatic/enableShared/`, it makes more sense since the actual option in the Makefile is about enabling shared libs.
