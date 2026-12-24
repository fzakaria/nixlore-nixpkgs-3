From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colm: enable strictDeps, __structuredAttrs, modernize
Date: Thu, 24 Dec 2026 10:09:53 +0000
Message-ID: <595626.r6494584765@nixpkgs.nixlore.dev>
In-Reply-To: <595626@nixpkgs.nixlore.dev>
References: <595626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595626#pullrequestreview-6494584765
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`colm` has only one consumer in nixpkgs (`ragel`), so I I did a nixpkgs-review on consumers two-deep. I had to start freeing up disk space and apparently I purged the cache directory along the way and I couldn't auto-report anymore, but

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/595626
--------- Report for 'x86_64-linux' ---------
9 packages built:
colm ragel catboost arpa2common vectorscan rspamd gpick roc-toolkit mgmt
```

So this looks good and I can do the same for https://github.com/NixOS/nixpkgs/pull/597600 (unfortunately staging has moved so it's another large rebuild :-/ )

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
