From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngpp: darwin support
Date: Thu, 11 Jan 2018 21:22:06 +0000
Message-ID: <33756.c357065326@nixpkgs.nixlore.dev>
In-Reply-To: <33756@nixpkgs.nixlore.dev>
References: <33756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33756#issuecomment-357065326
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disabled sandboxing on the builders, seems like there's a some kind of problem with propagating impure dependencies.
