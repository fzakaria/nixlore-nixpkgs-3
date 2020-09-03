From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: binutils-2.31.1: 11 advisories
Date: Thu, 03 Sep 2020 12:42:30 +0000
Message-ID: <88271.c686462392@nixpkgs.nixlore.dev>
In-Reply-To: <88271@nixpkgs.nixlore.dev>
References: <88271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88271#issuecomment-686462392
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2018-17358: Fixed upstream at [3083813](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=30838132997e6a3cfe3ec11c58b32b22f6f6b102), released as version 2.32. See [PR 23686](https://sourceware.org/bugzilla/show_bug.cgi?id=23686).
- CVE-2018-17359: Fixed upstream at [3083813](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=30838132997e6a3cfe3ec11c58b32b22f6f6b102), released as version 2.32. See [PR 23686](https://sourceware.org/bugzilla/show_bug.cgi?id=23686).
- CVE-2018-17360: Fixed upstream at [cf93e9c](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=cf93e9c2cf8f8b2566f8fc86e961592b51b5980d), released as version 2.32. See [PR 23685](https://sourceware.org/bugzilla/show_bug.cgi?id=23685).
- CVE-2018-20623: Fixed upstream at [28e817c](https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=28e817cc440bce73691c03e01860089a0954a837), released as version 2.32. See [PR 24049](https://sourceware.org/bugzilla/show_bug.cgi?id=24049).
- CVE-2018-20651: Fixed upstream at [54025d5](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=54025d5812ff100f5f0654eb7e1ffd50f2e37f5f), released as version 2.32. See [PR 24041](https://sourceware.org/bugzilla/show_bug.cgi?id=24041).
- CVE-2018-20657: Marked as RESOLVED WONTFIX upstream. See [GCC PR 88539](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=88539).
  [RHSA-2019:3352](https://access.redhat.com/errata/RHSA-2019:3352) indicates that RHEL 8.1 contains a fix for this vulnerability, so we could backport a patch.
- CVE-2018-20671: Fixed upstream at [11fa9f1](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=11fa9f134fd658075c6f74499c780df045d9e9ca), released as 2.32. See [PR 24005](https://sourceware.org/bugzilla/show_bug.cgi?id=24005).
- CVE-2018-20673: Not fixed upstream yet. See [PR 24039](https://sourceware.org/bugzilla/show_bug.cgi?id=24039) and [GCC PR 88783](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=88783).
- CVE-2018-20712: Not fixed upstream yet. See [PR 24043](https://sourceware.org/bugzilla/show_bug.cgi?id=24043) and [GCC PR 88629](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=88629).
- CVE-2018-1000876: Fixed upstream at [3a551c7](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=3a551c7a1b80fca579461774860574eabfd7f18f), released as 2.32. See [PR 23994](https://sourceware.org/bugzilla/show_bug.cgi?id=23994).
- CVE-2019-1010204: Not fixed upstream yet. See [PR 23765](https://sourceware.org/bugzilla/show_bug.cgi?id=23765).

Related PR(s): https://github.com/NixOS/nixpkgs/pull/89793
