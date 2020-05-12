From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `networking.domain` is ignored
Date: Tue, 12 May 2020 19:01:29 +0000
Message-ID: <87633.c627532281@nixpkgs.nixlore.dev>
In-Reply-To: <87633@nixpkgs.nixlore.dev>
References: <87633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87633#issuecomment-627532281
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blitz yes, unfortunately the current behaviour is far from ideal :o

There's already #10183 (and probably other PRs/issues) so I'll close this issue to avoid splitting the discussion, but thanks for the report.
My attempt to fix this was #76542. It worked for me and I didn't see any big issues with that approach, but others seem to prefer using `nss-myhostname` instead (but I didn't have time to have another look at this).
