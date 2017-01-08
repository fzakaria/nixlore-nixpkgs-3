From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: disable fragile tests on darwin
Date: Sun, 08 Jan 2017 14:28:43 +0000
Message-ID: <21741.c271154406@nixpkgs.nixlore.dev>
In-Reply-To: <21741@nixpkgs.nixlore.dev>
References: <21741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21741#issuecomment-271154406
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's good, but it's a shame that such an important package stays broken on `darwin` as often as it is. The false premises given for rejecting this patch and delaying any fix are pretty disappointing. That the preferred fix is either more fragile or less commonly used in `nixpkgs`, or both, is concerning for future maintenance. Here's hoping for smoother updates in the future!
