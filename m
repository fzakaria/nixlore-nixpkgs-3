From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinc: fix darwin build
Date: Wed, 05 Sep 2018 14:21:38 +0000
Message-ID: <46092.c418749001@nixpkgs.nixlore.dev>
In-Reply-To: <46092@nixpkgs.nixlore.dev>
References: <46092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46092#issuecomment-418749001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46092&attempt_id=39db4368-5314-47cc-b968-9696a796737b)

Attempted: python36Packages.spacy, python27Packages.spacy

Partial log (click to expand)
```
Requirement already satisfied: coverage>=4.0 in /nix/store/cs1vfk8fmxbx98bapb9vvrp45wpkrgmh-python3.6-coverage-4.5.1/lib/python3.6/site-packages (from hypothesis>=2->thinc>=6.10.3->spacy==2.0.12) (4.5.1)
Installing collected packages: spacy
Successfully installed spacy-2.0.12
/private/tmp/nix-build-python3.6-spacy-2.0.12.drv-0/spacy-2.0.12
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vijwrn3cdi0aqm4i9g7qamhmv48mc5i5-python3.6-spacy-2.0.12/lib  /nix/store/vijwrn3cdi0aqm4i9g7qamhmv48mc5i5-python3.6-spacy-2.0.12/bin
patching script interpreter paths in /nix/store/vijwrn3cdi0aqm4i9g7qamhmv48mc5i5-python3.6-spacy-2.0.12
/nix/store/vijwrn3cdi0aqm4i9g7qamhmv48mc5i5-python3.6-spacy-2.0.12
/nix/store/6whi7cnilsssxb2gb34m4k8sqgjvx8zy-python2.7-spacy-2.0.12
```
