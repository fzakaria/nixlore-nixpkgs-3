From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Fri, 22 May 2020 12:17:49 +0000
Message-ID: <87853.c632662894@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-632662894
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This spawned a bunch of discussion in #nixos-dev yesterday.

The problem here is that now github actions and oforg both have their own unrelated checks which means if one or the other doesn't run everything still looks good (which happened today). I'm not aware of any particular problems with GitHub actions but after giving it some thought I'm not in favour of depending on multiple CI systems for status checks.
