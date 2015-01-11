From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Updated chromium-browser versions
Date: Sun, 11 Jan 2015 22:26:10 +0000
Message-ID: <5717.c69514906@nixpkgs.nixlore.dev>
In-Reply-To: <5717@nixpkgs.nixlore.dev>
References: <5717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5717#issuecomment-69514906
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the build failed with an ICE.
FWIW, I built it on my machine as an out-of-tree build against an otherwise pretty vanilla stable-channel system and I'm writing this message from the latest chromium-stable that resulted `39.0.2171.95 (64-bit)`.

```
$ nix-channel --list
nixos https://nixos.org/channels/nixos-14.12
```

Should I have filed the pull request against the 14.12 branch?
