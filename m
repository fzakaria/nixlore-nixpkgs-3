From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for INI generator
Date: Fri, 22 Nov 2019 12:45:20 +0000
Message-ID: <73872.c557518445@nixpkgs.nixlore.dev>
In-Reply-To: <73872@nixpkgs.nixlore.dev>
References: <73872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73872#issuecomment-557518445
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse

> can't you just drop the `extraConfig` option?

What about the already existing configurations using `extraConfig`? This is a breaking change.

---

> Are you sure you want to set the value of `config` in the `default`?

Great question. Is the default value always overwritten, and not merged? If yes, I can define a set with default values and merge it with user config on write.
