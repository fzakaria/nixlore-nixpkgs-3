From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: 4.19 -> 5.4
Date: Tue, 28 Jan 2020 19:43:16 +0000
Message-ID: <78713.r349651568@nixpkgs.nixlore.dev>
In-Reply-To: <78713@nixpkgs.nixlore.dev>
References: <78713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78713#pullrequestreview-349651568
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to point out 5.4 behaves weird when using VRFs (just run the test from #78476 with `linuxPackages_5_4`). Apart from that, the kernel seems perfectly fine, using it on several setups, so overall :+1:
