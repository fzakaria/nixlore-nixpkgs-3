From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: at-spi2-core has a large closure size
Date: Sat, 10 Sep 2022 11:57:27 +0000
Message-ID: <62421.c1242713602@nixpkgs.nixlore.dev>
In-Reply-To: <62421@nixpkgs.nixlore.dev>
References: <62421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62421#issuecomment-1242713602
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did #66634 only fix this for NixOS? I'm seeing `systemd-249.5` adding ~100 MiB to the closure of `at-spi2-core-2.42.0` on non-NixOS.

Issue title has a typo in the package name BTW.
