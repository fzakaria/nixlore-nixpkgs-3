From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asyncssh: 2.24.1 -> 2.24.2
Date: Sat, 19 Dec 2026 10:37:58 +0000
Message-ID: <596748.c7865515414@nixpkgs.nixlore.dev>
In-Reply-To: <596748@nixpkgs.nixlore.dev>
References: <596748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596748#issuecomment-7865515414
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused minor eval failure in `python3Packages.sshfs`. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/604600
