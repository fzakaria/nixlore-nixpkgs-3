From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Sun, 05 Mar 2017 18:29:58 +0000
Message-ID: <23393.c284249541@nixpkgs.nixlore.dev>
In-Reply-To: <23393@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#issuecomment-284249541
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have `darwin.xnu` and that includes the mach_vm.defs file. My build machine does not have xcode installed (like the hydra build machines).
