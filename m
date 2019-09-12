From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: fixing builds
Date: Thu, 12 Sep 2019 10:20:21 +0000
Message-ID: <68370.c530762423@nixpkgs.nixlore.dev>
In-Reply-To: <68370@nixpkgs.nixlore.dev>
References: <68370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68370#issuecomment-530762423
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Should I do them against release-19.09 directly going forward?

No, you've been doing everything right :) the only case where a PR should only go against release-19.09 is if the bug doesn't exist in master.
