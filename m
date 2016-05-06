From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: 4.5.2 -> 4.5.3
Date: Fri, 06 May 2016 16:10:58 +0000
Message-ID: <15277.c217486754@nixpkgs.nixlore.dev>
In-Reply-To: <15277@nixpkgs.nixlore.dev>
References: <15277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15277#issuecomment-217486754
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus hah, that falls somewhat short of what the out-of-the-box experience should be ... If you enable `security.grsecurity.sysctl`, you will at least be able to affect much of the grsec configuration, notably chroot restrictions, without rebuilding the kernel.
