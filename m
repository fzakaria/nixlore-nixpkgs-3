From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iperf: broken on darwin
Date: Tue, 08 Nov 2016 21:53:55 +0000
Message-ID: <19669.c259271537@nixpkgs.nixlore.dev>
In-Reply-To: <19669@nixpkgs.nixlore.dev>
References: <19669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19669#issuecomment-259271537
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, adding _mach_init_routine to the system_kernel_symbols gets iperf working again. No issues in anything else I use. I'll submit a PR tonight if I remember.
