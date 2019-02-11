From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: set BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 on Darwin
Date: Mon, 11 Feb 2019 21:57:49 +0000
Message-ID: <55582.c462511161@nixpkgs.nixlore.dev>
In-Reply-To: <55582@nixpkgs.nixlore.dev>
References: <55582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55582#issuecomment-462511161
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did not seem to help with building bazel-watcher on [Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/bazel-watcher.x86_64-darwin). I believe this is still a good idea as every Bazel user on Darwin must set this variable manually to get it to work. @Profpatsch what do you think?
