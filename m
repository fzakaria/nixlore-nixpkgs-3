From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run x86 binaries on x86_64 (Exec format error)
Date: Thu, 20 Dec 2018 00:18:50 +0000
Message-ID: <51097.c448802888@nixpkgs.nixlore.dev>
In-Reply-To: <51097@nixpkgs.nixlore.dev>
References: <51097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51097#issuecomment-448802888
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the hardened kernel shouldn't set `IA32_EMULATION n` when NixOS' `bootstrap-tools/bin/bash` is an `ELF 32-bit LSB executable`?
