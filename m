From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable codegen units and parallel building
Date: Sat, 14 Jan 2017 16:35:47 +0000
Message-ID: <21742.c272635261@nixpkgs.nixlore.dev>
In-Reply-To: <21742@nixpkgs.nixlore.dev>
References: <21742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21742#issuecomment-272635261
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll change it back to `enableParallelBuilding=false`, but I don't understand why I did not run into it. I've built rustc about 10-15 times with these changes now.
