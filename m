From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM: fix cross compilation (llvm_6 & llvm_7)
Date: Mon, 14 Jan 2019 11:44:08 +0000
Message-ID: <52031.c453978084@nixpkgs.nixlore.dev>
In-Reply-To: <52031@nixpkgs.nixlore.dev>
References: <52031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52031#issuecomment-453978084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej closure size maybe? My intention was that it is also used for jit-compiling like in mesa and for cross-compiling we would have to rebuild it anyway as the default target changes. I have not measured the size difference though.
