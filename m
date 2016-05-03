From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unarj probably vulnerable to buffer overflows, directory traversal
Date: Tue, 03 May 2016 21:22:04 +0000
Message-ID: <7332.c216668518@nixpkgs.nixlore.dev>
In-Reply-To: <7332@nixpkgs.nixlore.dev>
References: <7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7332#issuecomment-216668518
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But nixpkgs is full of packages that ~~nothing~~ only _actual people_ depend on. Keep removing leaves and you end up with an empty tree.

Since it's not remotely exploitable and exactly because users only ever invoke it explicitly, I say we keep it as-is. If I do find a patch, or someone submits a PR to replace unarj with a patched arj, I'll certainly add it.

Removing packages that just _happen_ to have a known flaw, dangerously suggests that the remainder is in any way better... ;-)
