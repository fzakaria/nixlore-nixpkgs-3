From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 22:41:50 +0000
Message-ID: <38468.c379098192@nixpkgs.nixlore.dev>
In-Reply-To: <38468@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#issuecomment-379098192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38468&attempt_id=71048bcc-6d96-434a-87af-8e44e5e9f193)

Attempted: leveldb, libevent

The following builds were skipped because they don't evaluate on aarch64-linux: mesos

Partial log (click to expand)
```
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/pjfjyyc2334yznd45xn5gikn586fln3m-leveldb-1.18
/nix/store/chpc4cl16l7gxchc69q666sgx7szzm73-libevent-2.1.8
```
