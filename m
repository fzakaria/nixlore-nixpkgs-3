From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: 0.7.0 -> 0.12.0
Date: Thu, 12 Sep 2019 16:25:47 +0000
Message-ID: <68438.c530902465@nixpkgs.nixlore.dev>
In-Reply-To: <68438@nixpkgs.nixlore.dev>
References: <68438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68438#issuecomment-530902465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq I have not seen this with golang in particular. One recurring issue I saw, is that macOS used a case-insensitive filesystem (HFS+). If you have derivation produced by programs like go/cargo it could also depend on the program's version - which would be a bug of our fetcher in that case.
