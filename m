From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] np2kai: fix build with gcc 16, fix mainProgram
Date: Sat, 19 Dec 2026 23:00:10 +0000
Message-ID: <604835.c7876282385@nixpkgs.nixlore.dev>
In-Reply-To: <604835@nixpkgs.nixlore.dev>
References: <604835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604835#issuecomment-7876282385
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604835 --extra-nixpkgs-config '{ problems.handlers."gtk+".broken = "warn"; }'`
Commit: `c11b0285bd5e58f2c1eabcbffc5c77b08418ab6d`

---
### `x86_64-linux`

  ✅ 1 package built:

- np2kai
