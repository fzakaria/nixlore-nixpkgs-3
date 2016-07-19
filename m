From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc-arm-embedded: 5.2 -> 5.4
Date: Tue, 19 Jul 2016 10:41:58 +0000
Message-ID: <17091.c233595352@nixpkgs.nixlore.dev>
In-Reply-To: <17091@nixpkgs.nixlore.dev>
References: <17091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17091#issuecomment-233595352
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi: Thanks!

I see that up to now we've kept all the old versions (4.7, 4.8, 4.9, ...). So I don't think we should remove 5.2, one of the "middle" versions. Maybe this PR can just _add_ 5.4 (and move the default version)?

Unless some of those old versions are long-term-support versions, I think we should remove packages in chronological order and not create "holes".

Thoughts?
