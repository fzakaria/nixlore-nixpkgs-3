From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: support for aarch64 via binary bootstrap
Date: Thu, 27 Jul 2017 01:25:14 +0000
Message-ID: <27651.c318229992@nixpkgs.nixlore.dev>
In-Reply-To: <27651@nixpkgs.nixlore.dev>
References: <27651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27651#issuecomment-318229992
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there was a recent change to the `stdenv` that introduced recent Bash syntax (relative to the Bash version that ships on macOS), breaking Darwin's `stdenv` bootstrap. I think that's either being worked out, or maybe the commit(s) already landed on master, I can't recall.
