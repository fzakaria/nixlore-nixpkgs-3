From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: substituteInPlace: no warning when "--replace" doesn't match
Date: Fri, 16 Dec 2016 01:12:17 +0000
Message-ID: <21195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21195
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

substituteInPlace doesn't tell me when a "--replace " line doesn't match once. I'm thinking it should give some warning like:

```
substituteInPlace: line NN: "X" doesn't match anything in FILE
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21195
