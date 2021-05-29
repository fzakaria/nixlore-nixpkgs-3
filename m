From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our `element-desktop` is not built with encrypted chat search support
Date: Sat, 29 May 2021 22:20:00 +0000
Message-ID: <87752.c850907180@nixpkgs.nixlore.dev>
In-Reply-To: <87752@nixpkgs.nixlore.dev>
References: <87752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87752#issuecomment-850907180
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the solution to that error: Upstream is using Electron 12.x while we are using Electron 13.x.
