From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 39 (master)
Date: Sat, 05 May 2018 09:02:01 +0000
Message-ID: <38993.c386791318@nixpkgs.nixlore.dev>
In-Reply-To: <38993@nixpkgs.nixlore.dev>
References: <38993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38993#issuecomment-386791318
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coreutils`: my understanding of [upstream ML messages](http://lists.gnu.org/archive/html/coreutils/2017-12/msg00071.html) and their commits is that they decided the risk is not really fixable and updated the documentation.  We could rush applying the doc updates [like e.g. Fedora](https://src.fedoraproject.org/cgit/rpms/coreutils.git/tree/coreutils-8.29-CVE-2017-18018.patch), but I don't think it's really worth the mass rebuilds now.
