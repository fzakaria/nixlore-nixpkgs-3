From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 75: binutils-2.31.1: 6 advisories
Date: Thu, 03 Sep 2020 12:17:57 +0000
Message-ID: <68556.c686449334@nixpkgs.nixlore.dev>
In-Reply-To: <68556@nixpkgs.nixlore.dev>
References: <68556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68556#issuecomment-686449334
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2018-20623: Fixed upstream at [28e817c](https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=28e817cc440bce73691c03e01860089a0954a837), released as version 2.32. See [PR 24049](https://sourceware.org/bugzilla/show_bug.cgi?id=24049).
- CVE-2018-20651: Fixed upstream at [54025d5](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=54025d5812ff100f5f0654eb7e1ffd50f2e37f5f), released as version 2.32. See [PR 24041](https://sourceware.org/bugzilla/show_bug.cgi?id=24041).
- CVE-2018-20657: Marked as RESOLVED WONTFIX upstream. See [GCC PR 88539](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=88539).
  [RHSA-2019:3352](https://access.redhat.com/errata/RHSA-2019:3352) indicates that RHEL 8.1 contains a fix for this vulnerability, so we could backport a patch.
- CVE-2018-20671: Fixed upstream at [11fa9f1](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=11fa9f134fd658075c6f74499c780df045d9e9ca), released as 2.32. See [PR 24005](https://sourceware.org/bugzilla/show_bug.cgi?id=24005).
- CVE-2018-20673: Not fixed upstream yet. See [PR 24039](https://sourceware.org/bugzilla/show_bug.cgi?id=24039) and [GCC PR 88783](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=88783).
- CVE-2018-20712: Not fixed upstream yet. See [PR 24043](https://sourceware.org/bugzilla/show_bug.cgi?id=24043) and [GCC PR 88629](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=88629).

Related PR(s): https://github.com/NixOS/nixpkgs/pull/89793
