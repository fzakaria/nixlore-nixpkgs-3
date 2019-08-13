From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] intake: 0.4.4 -> 0.5.3
Date: Tue, 13 Aug 2019 04:41:24 +0000
Message-ID: <66412.c520686078@nixpkgs.nixlore.dev>
In-Reply-To: <66412@nixpkgs.nixlore.dev>
References: <66412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66412#issuecomment-520686078
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I kindof wish that ofborg would build all Python packages anytime one of them is changed in a PR. cc @grahamc
>
> that would be huge increase in computational volume. For stuff that <50 rebuilds, a local nix-review suffices. For larger, then it makes sense to use something like staging to experiment with many potentially large breaking changes.

hence the "I wish" :smile:

Anyway, thanks for your help @jonringer. I'll fix the Darwin issue and merge.
