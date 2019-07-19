From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Remove no commits maintainers
Date: Fri, 19 Jul 2019 05:47:02 +0000
Message-ID: <65054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65054
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Removing the maintainers that have no commits, checked by running

```bash
./maintainers/scripts/check-maintainer-github-handles.sh | grep -i "no commits"
```

It has to be decided whether we actually want this, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65054
base-commit: 59b08e6759c94cc1f4a1ff14a0aff24742d6cd62
