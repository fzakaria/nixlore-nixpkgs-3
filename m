From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump patchelf to 0.10
Date: Fri, 29 Mar 2019 11:49:07 +0000
Message-ID: <58518.c477969917@nixpkgs.nixlore.dev>
In-Reply-To: <58518@nixpkgs.nixlore.dev>
References: <58518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58518#issuecomment-477969917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patchelfUnstable` needs to point to this version now, and patchelfUnstable seems to include a patch to make it work with musl, which should probably be tested. Also maybe the tests can be enabled, unstable has them enabled for non-darwin.
