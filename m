From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 22:38:23 +0000
Message-ID: <75798.c569548290@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#issuecomment-569548290
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding upstreaming the patch to woff2: I don't have high hopes that it would be successful, look at https://github.com/google/woff2/pull/112, which tries to address the same issue (but did not work for me).

I opened https://gitlab.kitware.com/cmake/cmake/issues/20136 instead, that might at least get us a cleaner way for interacting with pkgconfig in a static context.
