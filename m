From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use pkg-config with split-outputs for static libs?
Date: Sun, 15 Feb 2026 11:08:23 +0000
Message-ID: <66461.c3904227245@nixpkgs.nixlore.dev>
In-Reply-To: <66461@nixpkgs.nixlore.dev>
References: <66461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66461#issuecomment-3904227245
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It improved the static/shared logic mess a bit, but I don't think it fully fixed this.

AFAICT it should be fully fixed since pkg-config now points to the static libdir as well. This issue will be closed automatically once the PR hits `master`.
