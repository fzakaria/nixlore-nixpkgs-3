From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Sat, 29 Mar 2025 15:10:04 +0000
Message-ID: <50209.c2763469856@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2763469856
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I just tested and found all of Zulip's Python dependencies work in uv2nix. It's more pleasant to write than poetry2nix. First draft of the flake.nix can be found [here](https://github.com/rht/zulip/tree/uv2nix). Current development discussion can be found at https://chat.zulip.org/#narrow/channel/3-backend/topic/provision.20via.20nix/with/2139893 (a web-public channel, hence doesn't require a login).
