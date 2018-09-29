From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Sat, 29 Sep 2018 20:42:31 +0000
Message-ID: <47448.c425674235@nixpkgs.nixlore.dev>
In-Reply-To: <47448@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#issuecomment-425674235
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb I was pointing to a specific revision because of my patch upstream https://github.com/bazelbuild/bazel-watcher/commit/4d5928eee3dd5843a1b55136d914b78fef7f25d0 that's needed for a successful packaging. But since my commit is just one after the released version v0.5.0, I have updated the PR to use the release and just import the patch.

PTAL.
