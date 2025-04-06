From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Sun, 06 Apr 2025 10:31:40 +0000
Message-ID: <50209.c2781353212@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2781353212
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need some help/advice. We decided to use services-flake instead of devenv to run a `postgresql` service when I do `nix run`. My reasoning is because this is closer to vanilla `nix flake` experience than having to run a `devenv` shell.

But how can I also setup a virtualenv in addition to that? Right now, only one of the two (either enabling postgres or setting up virtualenv) is uncommented: https://github.com/rht/zulip/blob/8288c8699b4ab7c8303af3fa089f1459f237562b/flake.nix#L230-L231. How to do both?
