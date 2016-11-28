From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-crome no longer installs on stable
Date: Mon, 28 Nov 2016 08:31:51 +0000
Message-ID: <20762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20762
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


it seems the debian archive for `google-chrome-stable/google-chrome-stable_54.0.2840.90-1_amd64.deb`
is gone

`/nix/store/fd8b4p1x55ydzc45hy3bclbvaj00cnnc-google-chrome-stable_54.0.2840.90-1_amd64.deb.drv` cant be made
```
$ nixos-version
16.09.1026.5ddaca1 (Flounder)
$ nix-env --version
nix-env (Nix) 1.11.4
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.1119.ece0cea"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20762
