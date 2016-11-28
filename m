From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] nodejs: Flag to disable building with openSSL
Date: Mon, 28 Nov 2016 02:55:41 +0000
Message-ID: <20513.c263172541@nixpkgs.nixlore.dev>
In-Reply-To: <20513@nixpkgs.nixlore.dev>
References: <20513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20513#issuecomment-263172541
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason this PR hasn't been merged is while it perhaps adds a useful option flag, it also adds extra edge cases that future maintainers need to watch and test for. These edge cases, plus the very likely small user base interested in this feature make it tough for me to justify merging, personally. This seems to me like a patch more appropriate for using local overrides, instead of an in-tree option.
