From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel 0.4 doesn't build on Darwin
Date: Sat, 21 Oct 2017 11:15:03 +0000
Message-ID: <30590.c338384290@nixpkgs.nixlore.dev>
In-Reply-To: <30590@nixpkgs.nixlore.dev>
References: <30590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30590#issuecomment-338384290
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replacing `/usr/bin/xcrun clang` with `clang` or `cc` usually fixes these kind of issues.
