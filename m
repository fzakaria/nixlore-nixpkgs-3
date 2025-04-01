From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 01 Apr 2025 14:56:55 +0000
Message-ID: <50209.c2769660043@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2769660043
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you mean something like `services.zulip.enable = true`?

Yes, that's what I mean. Personally I wouldn't mind at all whether it lives in `nixpkgs`, because I could happily depend directly on the flake from the Zulip repo and use it from there.

The main reason I ask is just that - while it seems doable to write a service module like that - I took a stab at it and I think I just have nowhere near enough context about the external dependencies of a running Zulip server to be able to put one together.
