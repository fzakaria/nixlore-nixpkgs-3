From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: binutils-2.31.1: 8 advisories
Date: Wed, 02 Oct 2019 08:22:30 +0000
Message-ID: <70082.c537389836@nixpkgs.nixlore.dev>
In-Reply-To: <70082@nixpkgs.nixlore.dev>
References: <70082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70082#issuecomment-537389836
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches for these:

* CVE-2018-1000876: https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=patch;h=3a551c7a1b80fca579461774860574eabfd7f18f
* CVE-2018-20623: https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=patch;h=28e817cc440bce73691c03e01860089a0954a837
* CVE-2018-20651: https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=patch;h=54025d5812ff100f5f0654eb7e1ffd50f2e37f5f
* CVE-2018-20657: upstream does not find it worthy to fix, 10 bytes memory leak in a short lived program
* CVE-2018-20671: https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=patch;h=11fa9f134fd658075c6f74499c780df045d9e9ca
* CVE-2018-20673: no upstream patch at this point
* CVE-2018-20712: no upstream patch at this point
* CVE-2019-1010204: RFC patch on the mailing list https://www.sourceware.org/ml/binutils/2019-08/msg00022.html
