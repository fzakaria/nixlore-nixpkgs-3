From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf-tools execsnoop does not work with 4.19 kernels
Date: Mon, 24 Dec 2018 04:23:09 +0000
Message-ID: <52752.c449684411@nixpkgs.nixlore.dev>
In-Reply-To: <52752@nixpkgs.nixlore.dev>
References: <52752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52752#issuecomment-449684411
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With [some Googling](https://www.google.com/search?q=%22execsnoop%22+4.19+kernel&ie=utf-8&oe=utf-8), I found a [4.19-related issue](https://github.com/iovisor/bcc/issues/2071) and discovered [BCC](https://github.com/iovisor/bcc) (`linuxPackages.bcc`), which [has an execsnoop written in Python](https://github.com/iovisor/bcc/blob/master/tools/execsnoop.py) that also works on 4.19 kernels.
