From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: 1.20171029 -> 1.20180328
Date: Wed, 04 Apr 2018 09:28:00 +0000
Message-ID: <38400.c378538646@nixpkgs.nixlore.dev>
In-Reply-To: <38400@nixpkgs.nixlore.dev>
References: <38400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38400#issuecomment-378538646
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the userspace binaries and libraries are now compiled from source in a separate `raspberrypi-tools` package, which does build on AArch64: 434722ba621ca85b0fbe195dddaa0eea5196e3c8. Their build system still disables some stuff when compiling on AArch64, though.
