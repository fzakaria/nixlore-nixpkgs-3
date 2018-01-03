From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build error for llvm_5 on NixOS (unstable)
Date: Wed, 03 Jan 2018 18:17:42 +0000
Message-ID: <33369.c355085585@nixpkgs.nixlore.dev>
In-Reply-To: <33369@nixpkgs.nixlore.dev>
References: <33369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33369#issuecomment-355085585
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to enable manpages by default because that brings in a bunch of extra dependencies. Perhaps it's better to make a separate drv for that to avoid confusion?
