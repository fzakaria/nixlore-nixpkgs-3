From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Fri, 15 May 2020 06:16:33 +0000
Message-ID: <87853.c629050577@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-629050577
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to make to ignore it in CI?

Doesn't look like this is possible with any of the actions available via github marketplace.

We could make our own linter using [editorconfig-checker](https://github.com/editorconfig-checker/editorconfig-checker) or similar but I don't want to start on that unless there is a consensus that we'll actually going to use it.
