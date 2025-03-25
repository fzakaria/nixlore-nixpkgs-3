From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 25 Mar 2025 16:01:34 +0000
Message-ID: <50209.c2751764545@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2751764545
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: @andersk had recently migrated the Python setup in Zulip server from pip-tools to uv in https://github.com/zulip/zulip/commit/d7556b40606364b0ac3c55512b43ad086d937c3b (last month), given that uv is preferable to Poetry. I think the next step is in trying uv2nix on Zulip server and see if it works without a hitch or if there are blockers to it.
