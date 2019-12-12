From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pass, gpg: decryption failed: No secret key
Date: Thu, 12 Dec 2019 07:24:36 +0000
Message-ID: <75551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75551
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
[2] milan@nixos> pass show firefox                                                                                                    ~
gpg: decryption failed: No secret key
[2] milan@nixos>       
```

**To Reproduce**

Current nixpkgs master, on NixOS.

**Expected behavior**

pass asks for master password and then shows whatever it should.

It used to work pretty fine up until ~two weeks old master.

When I boot that older instance of NixOS pass works as expected.

**Metadata**

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
milan@nixos> nix run nixpkgs.nix-info -c nix-info -m                                                                 /etc/nixos/nixpkgs
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75551
