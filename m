From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vault: add ui
Date: Thu, 21 Mar 2019 13:00:35 +0000
Message-ID: <42614.c475219094@nixpkgs.nixlore.dev>
In-Reply-To: <42614@nixpkgs.nixlore.dev>
References: <42614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42614#issuecomment-475219094
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have read your issues and PRs about JS assets a week or so  ago. Thanks to you I know how to bundle such a package now.

However I'm quite saddened by the answers on both sides of the aisle. [Upstream don't want](https://github.com/hashicorp/vault/issues/5622#issuecomment-433464768) to vendor in the assets for `vault` despite the fact that the organization that manage it, HashiCorp, does it for a similar project: `counsul`. And here we can't merge your PR because it's too bloated... This situation frustrate me because it looks like we will never get the web-ui for those kind of packages in NixOS when upstream don't want to compromise.

Writing this comment just made me realize that we didn't ask upstream to make available the compiled assets archive for each release, as [Mic92 asked](https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433599774). Maybe it's the way to go since it won't bloat either of the git repo.

Anyway I don't think this issue should be closed because it's not resolved.
