From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Wed, 16 Jan 2019 21:47:49 +0000
Message-ID: <50765.c454956115@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-454956115
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I don't think there's anything apart from maybe checking more tickboxes at the top. But these seem quite mysterious to me (first time nixpkgs PR), the only one I tried

```NIX_PATH=nixpkgs=/path/to/nixpkgs nix-shell -p nox --run "nox-review wip"``` tells

```No uncommit changes. Did you mean to use the "--against" option?```

Given the simplicity of the change maybe it is not needed to tick those, but up to you to say.
