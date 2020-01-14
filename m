From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 6.2.1 -> 7.0.1
Date: Tue, 14 Jan 2020 20:44:43 +0000
Message-ID: <76104.c574365378@nixpkgs.nixlore.dev>
In-Reply-To: <76104@nixpkgs.nixlore.dev>
References: <76104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76104#issuecomment-574365378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, the correct aarch platform is `aarch64`:

```
nix-repl> lib.platforms.aarch64
[ "aarch64-linux" "aarch64-darwin" "aarch64-none" ]
```
