From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Wed, 16 Jan 2019 22:29:36 +0000
Message-ID: <50765.c454968843@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-454968843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of [nix-review](https://github.com/Mic92/nix-review) pr 50765

  2 package failed to build:
- [bazel-deps](https://gist.github.com/f75705b89f68ea393feac2dea8941eb4)
  - [bazel-watcher](https://gist.github.com/Mic92/eb5852f7784e952256f8aca54b6fbeb6)

  1 package were build:
- bazel

However the error shown seems to be not related to this change.
