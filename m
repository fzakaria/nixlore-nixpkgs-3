From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.19.2 -> 1.20.0
Date: Tue, 29 Dec 2026 16:03:06 +0000
Message-ID: <605561.c8191506754@nixpkgs.nixlore.dev>
In-Reply-To: <605561@nixpkgs.nixlore.dev>
References: <605561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605561#issuecomment-8191506754
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it seems flaky, then sure.

I can't get it to fail again (rebuild ~3 more times) and I don't know enough to rule out the disabled sandbox playing a role. On `aarch64-darwin` running `nix build` with `--rebuild` does say the build is not deterministic which doesn't happen for `x86_64-linux`.

I'll disable it for now but I'm not sure its necessary and not just some user-error on my end after all.
