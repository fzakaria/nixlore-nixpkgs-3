From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lastpass-cli: 0.7.0 -> 0.9.0
Date: Tue, 08 Mar 2016 20:05:47 +0000
Message-ID: <13767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13767
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:

Before:

```
% lpass --version
LastPass CLI v0.7.0

% lpass login cheecheeo@gmail.com
Error: Peer certificate cannot be authenticated with given CA certificates.
```

After:

```
% nix-env --file $NIXPKGS -iA lastpass-cli
installing ‘lastpass-cli-0.9.0’

% lpass --version
LastPass CLI v0.9.0

% lpass login cheecheeo@gmail.com
Success: Logged in as cheecheeo@gmail.com.
```
###### More

cc @cstrahan

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13767
base-commit: 52ddcb264b40038b911142bc6945ca331d85c7e1
