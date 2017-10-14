From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot install sqitch on macOS
Date: Sat, 14 Oct 2017 10:15:16 +0000
Message-ID: <30389.c336625373@nixpkgs.nixlore.dev>
In-Reply-To: <30389@nixpkgs.nixlore.dev>
References: <30389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30389#issuecomment-336625373
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't darwin specific, buildEnv doesn't know how what to do with `/share` because it's a broken symlink.
