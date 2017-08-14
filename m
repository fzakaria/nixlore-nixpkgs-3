From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] curl: 7.55.0 -> 7.55.1
Date: Mon, 14 Aug 2017 17:03:50 +0000
Message-ID: <28264.c322247917@nixpkgs.nixlore.dev>
In-Reply-To: <28264@nixpkgs.nixlore.dev>
References: <28264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28264#issuecomment-322247917
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [changelog](https://curl.haxx.se/changes.html), they fixed the issue with `docs/libcurl`. We can probably remove my hacky fix in `postInstall`.
