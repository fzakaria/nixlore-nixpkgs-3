From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Fri, 13 Jul 2018 11:55:32 +0000
Message-ID: <42735.c404811744@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-404811744
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross ref: https://github.com/bazelbuild/bazel/pull/4860#issuecomment-404485804

There should probably be an issue upstream about adding `fetch=no` to the bootstrap and why it can’t find builtin packages if that’s set, which looks like a bug.

@GrahamcOfBorg build bazel
