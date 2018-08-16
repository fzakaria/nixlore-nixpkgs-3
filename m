From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivet: fix hash broken by upstream
Date: Thu, 16 Aug 2018 19:51:58 +0000
Message-ID: <45141.c413664577@nixpkgs.nixlore.dev>
In-Reply-To: <45141@nixpkgs.nixlore.dev>
References: <45141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45141#issuecomment-413664577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45141&attempt_id=9419d21b-7852-4bfe-81cc-44e8e61c7b02)

Attempted: rivet

Partial log (click to expand)
```
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.make-pgfplots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.rivet-which-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.rivet-mkhtml-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.rivet-mkanalysis-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1...
/nix/store/ynx1i4wy5ik9qsiqnal4r0kd55785vck-rivet-2.6.1
```
