From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing pager in pure env: git fails
Date: Thu, 08 Dec 2016 09:53:34 +0000
Message-ID: <20997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20997
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git diff
less -R: less: command not found

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.1219.c1068dc"

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20997
