From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 2.1.4 -> 2.1.5
Date: Thu, 31 Dec 2026 16:51:11 +0000
Message-ID: <609761.r6576511178@nixpkgs.nixlore.dev>
In-Reply-To: <609761@nixpkgs.nixlore.dev>
References: <609761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609761#pullrequestreview-6576511178
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Summary:

  PASS                            22599
  FAIL                                0

See the file fntests.log for additional details.

0 (of 642) .m files have no tests.
```

Also, we should note that 2.1.5 is the last release of statistics that will run on Octave 11. The next release of statistics will require Octave 12.
https://github.com/gnu-octave/statistics/releases/tag/release-2.1.5

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
