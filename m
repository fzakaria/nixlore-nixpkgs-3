From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.6 -> 0.4.8
Date: Fri, 03 Feb 2017 11:35:13 +0000
Message-ID: <21865.c277227081@nixpkgs.nixlore.dev>
In-Reply-To: <21865@nixpkgs.nixlore.dev>
References: <21865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21865#issuecomment-277227081
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to revive this after merge, but I just found out this fails to build for me with sandboxing enabled. It tries to download jsoncpp during build phase. @dbrock, maybe we're testing under different conditions? Can you verify? Thanks!
