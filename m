From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.5.3 -> 3.6.1
Date: Thu, 01 Nov 2018 07:44:50 +0000
Message-ID: <49460.c434959800@nixpkgs.nixlore.dev>
In-Reply-To: <49460@nixpkgs.nixlore.dev>
References: <49460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49460#issuecomment-434959800
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg wow, fantastic. Thanks for the effort! I think we should just disable aarch64 builds.
E.g.: `meta.broken = stdenv.isAarch64;`
