From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: split outputs and run tests
Date: Sun, 29 Jul 2018 12:02:54 +0000
Message-ID: <44166.c408671669@nixpkgs.nixlore.dev>
In-Reply-To: <44166@nixpkgs.nixlore.dev>
References: <44166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44166#issuecomment-408671669
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine also the `lib` output seems limited useful at the moment since we only use the binary which always depends on the library.
