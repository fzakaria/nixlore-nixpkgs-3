From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibletime: fix qt call is ambiguous build failure
Date: Thu, 17 Dec 2026 04:17:24 +0000
Message-ID: <602235.r6385029035@nixpkgs.nixlore.dev>
In-Reply-To: <602235@nixpkgs.nixlore.dev>
References: <602235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602235#pullrequestreview-6385029035
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream also [has incorporated this fix](https://github.com/bibletime/bibletime/commit/237910463609a08b6b5795b74d9217c7acb63d9b). If you wanted to, this could be amended to use fetchpatch and grab the upstream commit directly, I believe.

Reviewed-by: greg-hellings <greg-hellings@users.noreply.github.com>
