From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.loguru: 0.3.1 -> 0.3.2
Date: Fri, 23 Aug 2019 20:33:37 +0000
Message-ID: <67066.c524452967@nixpkgs.nixlore.dev>
In-Reply-To: <67066@nixpkgs.nixlore.dev>
References: <67066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67066#issuecomment-524452967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut succeeds for me on macos 10.13, but looking at the tests there's a bit of a telling factor - the use of `sleep` - so I'm not that surprised these tests aren't completely reliable. Perhaps should disable the `sleep`-reliant ones?
