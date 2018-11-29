From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Thu, 29 Nov 2018 11:19:26 +0000
Message-ID: <51179.c442798144@nixpkgs.nixlore.dev>
In-Reply-To: <51179@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#issuecomment-442798144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51179&attempt_id=a93f4afe-c97e-4142-a525-efccea82397a)

Attempted: python27Packages.boltons, python27Packages.face, python27Packages.glom, python37Packages.boltons, python37Packages.face, python37Packages.glom

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gs7vbfg6bphrqpw7bgwvlac3vzamlkxw-python3.7-glom-18.3.1/lib  /nix/store/gs7vbfg6bphrqpw7bgwvlac3vzamlkxw-python3.7-glom-18.3.1/bin
patching script interpreter paths in /nix/store/gs7vbfg6bphrqpw7bgwvlac3vzamlkxw-python3.7-glom-18.3.1
checking for references to /build in /nix/store/gs7vbfg6bphrqpw7bgwvlac3vzamlkxw-python3.7-glom-18.3.1...
wrapping `/nix/store/gs7vbfg6bphrqpw7bgwvlac3vzamlkxw-python3.7-glom-18.3.1/bin/glom'...
/nix/store/rdw80zngq7r51hrrc5v8a7v0rhvzd72b-python2.7-boltons-18.0.1
/nix/store/jpyxgdwhniixch3cqq9g922vrsg8pfkj-python2.7-face-0.1.0
/nix/store/c7rin0hxwfsy9kfr841a8cmjqx45diva-python2.7-glom-18.3.1
/nix/store/ycpdwiw9siwbhwc7cmzk5a2s90yqinrp-python3.7-boltons-18.0.1
/nix/store/zrk1v24zhjpbd1qpwgpvmqg45s4h20aa-python3.7-face-0.1.0
/nix/store/gs7vbfg6bphrqpw7bgwvlac3vzamlkxw-python3.7-glom-18.3.1
```
