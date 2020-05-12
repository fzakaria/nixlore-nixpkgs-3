From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 0.16.0 -> 0.17.1
Date: Tue, 12 May 2020 21:51:37 +0000
Message-ID: <87638.c627617690@nixpkgs.nixlore.dev>
In-Reply-To: <87638@nixpkgs.nixlore.dev>
References: <87638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87638#issuecomment-627617690
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could disable jemalloc support for static builds in the meantime.

Not sure if that would work. There are other non-optional vendored libraries like uriparser.
