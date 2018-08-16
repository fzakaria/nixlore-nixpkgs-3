From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hisat2: init 2.1.0
Date: Thu, 16 Aug 2018 08:44:32 +0000
Message-ID: <45102.c413471599@nixpkgs.nixlore.dev>
In-Reply-To: <45102@nixpkgs.nixlore.dev>
References: <45102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45102#issuecomment-413471599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45102&attempt_id=63ed728c-06d7-4d63-9229-dbfee566cb14)

Attempted: hisat2

Partial log (click to expand)
```
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/extract_exons.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/hisatgenotype_extract_reads.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/hisat2-inspect: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/hisat2_simulate_reads.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/hisat2_extract_snps_haplotypes_VCF.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/hisatgenotype.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/hisat2_extract_snps_haplotypes_UCSC.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0/bin/hisat2_extract_splice_sites.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0...
/nix/store/k398a1i35li0racraydnfwag778kdq5j-hisat2-2.1.0
```
