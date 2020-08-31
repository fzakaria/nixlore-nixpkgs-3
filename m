From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: Add kernels with rt patchset
Date: Mon, 31 Aug 2020 10:00:38 +0000
Message-ID: <59268.c683685559@nixpkgs.nixlore.dev>
In-Reply-To: <59268@nixpkgs.nixlore.dev>
References: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268#issuecomment-683685559
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to add linux-rt (5.4 and 5.6) in #96702. It is based on the same kernel sources as the main kernel, is similar to packaging the main kernels, automatically enables PREEMPT_RT (which makes it equivalent to `musnix.kernel.realtime = true;`), and has autoupdater.
