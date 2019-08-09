From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Fri, 09 Aug 2019 12:53:57 +0000
Message-ID: <57429.c519908010@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-519908010
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice PR! I'm also for the rename to `enableReload` and for defaulting it to `true`. This behavior is preferable for most people by far. We can use the release notes to mention the change in behavior.

An internal `exposeConfig` option might be nice yeah, but I think this can be done in a separate PR to move this one along fast.
