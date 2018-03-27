From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmwareLinuxNonfree: 2018-01-04 -> 2018-03-20
Date: Tue, 27 Mar 2018 22:54:15 +0000
Message-ID: <37930.c376701988@nixpkgs.nixlore.dev>
In-Reply-To: <37930@nixpkgs.nixlore.dev>
References: <37930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37930#issuecomment-376701988
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks as if the iwlwifi firmware has also been merged into the main firmware repository: https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=f0e78fc60ae351ccfa18edf817bc09a38a8ac2e8

Maybe we can remove our hack to merge both repos.
