From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 63: binutils-2.30: 1 advisory
Date: Mon, 08 Apr 2019 05:10:20 +0000
Message-ID: <57138.c480685582@nixpkgs.nixlore.dev>
In-Reply-To: <57138@nixpkgs.nixlore.dev>
References: <57138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57138#issuecomment-480685582
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that yes, binutils-2.30 is still in the 18.09 channel:
```sh
nixos-version
18.09.2474.222950952f1 (Jellyfish)
```

An with a lot of CVEs: 
```sh
vulnix --system
...
------------------------------------------------------------------------
binutils-2.30

CVEs:
	CVE-2018-10372
	CVE-2018-10373
	CVE-2018-10534
	CVE-2018-10535
	CVE-2018-12641
	CVE-2018-12697
	CVE-2018-12698
	CVE-2018-12699
	CVE-2018-12700
	CVE-2018-12934
	CVE-2018-13033
	CVE-2018-6543
	CVE-2018-6759
	CVE-2018-6872
...
```

But this particular CVE seems to be REJECTED from the source:
https://nvd.nist.gov/vuln/detail/CVE-2018-14038
