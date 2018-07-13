From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Fri, 13 Jul 2018 16:16:42 +0000
Message-ID: <42735.c404881145@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-404881145
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would wait on merging this anyway until Bazel [0.15.1](https://github.com/bazelbuild/bazel/issues/5591) is released. Bazel 0.15.0 is broken on Mac. See https://github.com/bazelbuild/bazel/issues/5468 for context.
