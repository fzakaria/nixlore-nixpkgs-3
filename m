From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix boto3 build for Python 3 and 2.
Date: Mon, 01 Feb 2016 13:09:52 +0000
Message-ID: <12744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12744
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with nox-review:

```
Building in /tmp/nox-review-uag8zscu: python27Packages.boto3 pypyPackages.boto3 python34Packages.boto3 python35Packages.boto3
[...]
lrwxrwxrwx 1 tom tom 65 Feb  1 12:22 result -> /nix/store/lymmibfyirv9ksdyrf5sxjmw5k7kw1d8-python2.7-boto3-1.2.2
lrwxrwxrwx 1 tom tom 63 Feb  1 12:22 result-2 -> /nix/store/4chjsk2v1zrw05l4hczr77iahfhnbn27-pypy4.0-boto3-1.2.2
lrwxrwxrwx 1 tom tom 65 Feb  1 12:22 result-3 -> /nix/store/y80lfh4fdjlyfgwvq8lyxbdbc6vs6g6v-python3.4-boto3-1.2.2
lrwxrwxrwx 1 tom tom 65 Feb  1 12:22 result-4 -> /nix/store/3nzpdp70qrkk0cccdv7rr8iifhbaiphf-python3.5-boto3-1.2.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12744
base-commit: 0c5ad78c18526425d57f3052790a53f67a3e2749
