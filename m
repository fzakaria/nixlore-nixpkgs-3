From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Mon, 16 Jul 2018 15:54:21 +0000
Message-ID: <43616.c405295120@nixpkgs.nixlore.dev>
In-Reply-To: <43616@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#issuecomment-405295120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43616&attempt_id=1220a953-2321-45c8-8455-4cd091016238)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=802, Tests=18597, 199 wallclock secs (85.12 usr 17.62 sys + 2748.74 cusr 7085.20 csys = 9936.68 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.1/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.1/t'
make[1]: Leaving directory '/build/git-2.17.1/t'
/nix/store/q7mvbajifj0imyvmvk38ij53bq3lkc4i-git-2.17.1
```
