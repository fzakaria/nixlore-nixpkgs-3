From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update pull request template to include nix show-config for sandbox check in 18.09
Date: Mon, 05 Mar 2018 13:53:12 +0000
Message-ID: <36342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36342
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

it should contain something like:

```console
$ nix show-config | grep 'sandbox ='
sandbox = true
```

to figure out if sandbox builds are enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36342
