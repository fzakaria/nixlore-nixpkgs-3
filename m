From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aggregateModules: Fix no-module case
Date: Fri, 18 Dec 2026 21:36:29 +0000
Message-ID: <579390.c7854023447@nixpkgs.nixlore.dev>
In-Reply-To: <579390@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390#issuecomment-7854023447
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes Mobile NixOS. Without this PR, I can't build the Linux kernel for my device anymore but with this PR applied, I can again.
