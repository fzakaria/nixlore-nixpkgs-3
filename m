From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Fri, 29 Jun 2018 16:27:23 +0000
Message-ID: <38636.c401405772@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-401405772
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve got actually more failures with 2.17.1:

```
Test Summary Report
-------------------
t0050-filesystem.sh                              (Wstat: 256 Tests: 10 Failed: 2)
  Failed tests:  9-10
  Non-zero exit status: 1
t3200-branch.sh                                  (Wstat: 256 Tests: 137 Failed: 1)
  Failed test:  137
  Non-zero exit status: 1
t5601-clone.sh                                   (Wstat: 256 Tests: 102 Failed: 1)
  Failed test:  98
  Non-zero exit status: 1
t6039-merge-ignorecase.sh                        (Wstat: 256 Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=802, Tests=18590, 1999 wallclock secs ( 9.11 usr  3.80 sys + 1602.99 cusr 2950.18 csys = 4566.08 CPU)
Result: FAIL
````
