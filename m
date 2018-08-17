From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hisat2: init 2.1.0
Date: Fri, 17 Aug 2018 12:18:25 +0000
Message-ID: <45102.c413847803@nixpkgs.nixlore.dev>
In-Reply-To: <45102@nixpkgs.nixlore.dev>
References: <45102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45102#issuecomment-413847803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45102&attempt_id=5f162021-903f-4206-a650-d647740707d0)

Attempted: hisat2

Partial log (click to expand)
```
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/hisatgenotype_extract_reads.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/hisat2_extract_splice_sites.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/hisat2_extract_exons.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/hisat2-build: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/hisatgenotype_extract_vars.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/hisat2_extract_snps_haplotypes_UCSC.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/hisatgenotype_locus.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0/bin/extract_splice_sites.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0...
/nix/store/f53k9kdp52b0dfwqcpl5zhfabynl6zr3-hisat2-2.1.0
```
