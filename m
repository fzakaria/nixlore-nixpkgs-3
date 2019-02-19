From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Tue, 19 Feb 2019 11:50:40 +0000
Message-ID: <52685.c465099717@nixpkgs.nixlore.dev>
In-Reply-To: <52685@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#issuecomment-465099717
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually testing it again now, it *does* work to simply add `fzfWrapper` to the `dependencies` of `fzf-vim`. I probably opened this PR before looking deeper into the plugin system and fixing the dependency management for the native plugin implementation (https://github.com/NixOS/nixpkgs/pull/52767).

Can you confirm that this also works for you @Ma27?
