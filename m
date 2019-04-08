From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meson: don't set CC and CXX
Date: Mon, 08 Apr 2019 19:57:13 +0000
Message-ID: <59041.c480983293@nixpkgs.nixlore.dev>
In-Reply-To: <59041@nixpkgs.nixlore.dev>
References: <59041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59041#issuecomment-480983293
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious: why did you close this?

Talking to @ericson2314, it turns out meson treats CC and CXX as the build cc and build cxx. So it looks like that is legitimate to set it like this.
