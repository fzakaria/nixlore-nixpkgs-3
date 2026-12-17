From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Thu, 17 Dec 2026 08:43:41 +0000
Message-ID: <553735.r6387707826@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#pullrequestreview-6387707826
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I also happen to think that the `lib` module is rather sparsely equipped. However, I cannot get on board with these changes. I find myself having to check the source code or [noogle](https://noogle.dev/) on a regular basis—something that really shouldn't be necessary. Ideally, a function's name should clearly indicate what it expects from the user; unfortunately, your function names don't convey that to me. Furthermore—just as an aside—it is extremely easy to confuse `mkEnableOption` with `mkEnabledOption`. This is bound to lead to many unexpected errors, especially for new contributors. I consider this a really bad idea.
