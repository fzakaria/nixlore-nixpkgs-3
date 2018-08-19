From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strelka: init 2.9.5
Date: Sun, 19 Aug 2018 11:00:31 +0000
Message-ID: <44250.c414119730@nixpkgs.nixlore.dev>
In-Reply-To: <44250@nixpkgs.nixlore.dev>
References: <44250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44250#issuecomment-414119730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44250&attempt_id=370ba1c9-4202-40dc-9f92-e607c086db81)

Attempted: strelka

Partial log (click to expand)
```
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5/libexec/updateNoPassedVariantGTsFilter.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python2"
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5/libexec/vcfCmdlineSwapper.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python2"
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5/bin/runStrelkaSomaticWorkflowDemo.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5/bin/configureStrelkaSomaticWorkflow.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python2"
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5/bin/configureStrelkaGermlineWorkflow.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python2"
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5/bin/runStrelkaGermlineWorkflowDemo.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5...
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5/lib/python/pyflow /build/source/build
/build/source/build
/nix/store/yfp0xxr0khxfj1kfh6a063xchm84b1c6-strelka-2.9.5
```
