From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syntax errors in manual: {} without ; after
Date: Sun, 10 Feb 2019 12:04:03 +0000
Message-ID: <55506.c462126784@nixpkgs.nixlore.dev>
In-Reply-To: <55506@nixpkgs.nixlore.dev>
References: <55506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55506#issuecomment-462126784
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving out the outermost `;` is a syntax error in some contexts but not all, for example, when used in a list or inside a parenthesized expression. I therefore prefer to leave it out in the documentation, primarily for esthetic reasons.
