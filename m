From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 47 (master)
Date: Sat, 22 Sep 2018 06:01:48 +0000
Message-ID: <47121.c423719517@nixpkgs.nixlore.dev>
In-Reply-To: <47121@nixpkgs.nixlore.dev>
References: <47121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47121#issuecomment-423719517
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some initial investigations:

`CVE-2018-12900` (libtiff) is marked as "no upstream fix yet" in [Ubuntu's tracker](https://people.canonical.com/~ubuntu-security/cve/2018/CVE-2018-12900.html).

`CVE-2018-14423` (openjpeg) was reported [on July 16th](https://github.com/uclouvain/openjpeg/issues/1123) but appears to not have a fix yet (unmerged PR is [here](https://github.com/uclouvain/openjpeg/pull/1139)).

`CVE-2018-1121` (procps) - "As of 2018-09-12 no upstream fix is available" from [here](https://people.canonical.com/~ubuntu-security/cve/2018/CVE-2018-1121.html).

`CVE-2018-14345` (sddm) - #43978 

`CVE-2018-13410` (zip) - This appears to be disputed:
> NOTE: it is unclear whether there are realistic scenarios in which an untrusted party controls the -TT value, given that the entire purpose of -TT is execution of arbitrary commands.
