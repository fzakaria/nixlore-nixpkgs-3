From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: guard against an easy mistake
Date: Sun, 12 Aug 2018 11:25:45 +0000
Message-ID: <44928.c412336237@nixpkgs.nixlore.dev>
In-Reply-To: <44928@nixpkgs.nixlore.dev>
References: <44928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44928#issuecomment-412336237
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we have these helper functions? They don't provide any meaningful abstraction over literal strings IMHO.
