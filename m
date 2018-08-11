From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: include docker-credential-gcloud script
Date: Sat, 11 Aug 2018 04:15:24 +0000
Message-ID: <44886.c412249458@nixpkgs.nixlore.dev>
In-Reply-To: <44886@nixpkgs.nixlore.dev>
References: <44886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44886#issuecomment-412249458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44886&attempt_id=615ee609-db8c-4328-9bd4-1fd59628bce5)

Attempted: google-cloud-sdk

Partial log (click to expand)
```
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/.bq-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/.git-credential-gcloud.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/endpointscfg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/.docker-credential-gcloud-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/.gcloud-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/bootstrapping/bq.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/bootstrapping/install.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0/google-cloud-sdk/bin/bootstrapping/gsutil.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0...
/nix/store/d5nc4sy0c97jj99ccz67mrbfnc39ci8j-google-cloud-sdk-206.0.0
```
