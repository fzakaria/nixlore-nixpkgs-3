From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick6: 6.9.10-68 -> 6.9.10-69, imagemagick7: 7.0.8-68 -> 7.0.9-0
Date: Fri, 01 Nov 2019 15:50:01 +0000
Message-ID: <72098.c548839693@nixpkgs.nixlore.dev>
In-Reply-To: <72098@nixpkgs.nixlore.dev>
References: <72098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72098#issuecomment-548839693
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle gscan2pdf still seems to fail for me:

```
Test Summary Report
-------------------
t/1111_save_pdf.t                           (Wstat: 512 Tests: 9 Failed: 2)
  Failed tests:  5-6
  Non-zero exit status: 2
t/232_analyse_dark.t                        (Wstat: 256 Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
t/357_unpaper_rtl.t                         (Wstat: 256 Tests: 3 Failed: 1)
  Failed test:  3
  Non-zero exit status: 1
t/52_process_chain_udt.t                    (Wstat: 256 Tests: 1 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=231, Tests=1083, 371 wallclock secs ( 1.45 usr  0.40 sys + 180.61 cusr 79.91 csys = 262.37 CPU)
Result: FAIL
Failed 4/231 test programs. 5/1083 subtests failed.
```
