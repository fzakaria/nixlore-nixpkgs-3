From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do we need LLVM 3.3 through 3.7 in nixpkgs?
Date: Mon, 11 Jan 2016 00:56:25 +0000
Message-ID: <12310.c170411499@nixpkgs.nixlore.dev>
In-Reply-To: <12310@nixpkgs.nixlore.dev>
References: <12310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12310#issuecomment-170411499
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia is using 3.3. I would prefer if we keep 3.6 for personal reasons (Mesa's r600 driver is broken with 3.7). In general, LLVM has 0% API compatibility between versions, so I would vote for keeping any version without a compelling reason to drop it.
