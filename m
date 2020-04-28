From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Tue, 28 Apr 2020 20:59:59 +0000
Message-ID: <85026.r402207487@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#pullrequestreview-402207487
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm very happy with these changes.

I know it breaks earlier use of `withExtensions`, but I really like the improvements of how it's used so I think it's worth that trade-off.

Unless people have strong opinions against this PR, I plan to merge it by tomorrow night (CEST) around 20:00.

That is about 21 hours from this comment.

I'll also give a go at dropping `phpXYbase` attributes from being dropped before merge since they aren't actually needed anymore.

Reviewed-by: etu <etu@users.noreply.github.com>
