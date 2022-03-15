From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_testing.perf (5.1.0-rc7) fails to compile
Date: Tue, 15 Mar 2022 16:40:22 +0000
Message-ID: <60891.c1068205707@nixpkgs.nixlore.dev>
In-Reply-To: <60891@nixpkgs.nixlore.dev>
References: <60891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60891#issuecomment-1068205707
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Easy fix: missing `libopcodes` in the `buildInputs`, which it would normally expect to be installed alongside/with `libbfd` (but we have them separate).

Thank you so much @thoughtpolice from 3 years ago!
Got the same issue on another project (not related to perf) and I think I would have lost so much time debugging this :)
