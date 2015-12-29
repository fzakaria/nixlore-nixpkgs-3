From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Tue, 29 Dec 2015 19:06:45 +0000
Message-ID: <11798.c167854858@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167854858
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, right, because the build failed. Can you check the dependency tree of the cc-wrapper that's closest to stdenv?
