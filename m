From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlp: Missing x86_energy_perf_policy
Date: Mon, 09 Nov 2015 13:39:05 +0000
Message-ID: <10922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10922
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ sudo tlp stat
[...]
x86_energy_perf_policy: program not installed.
```

I found some references about that on the web:
- https://projects.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/linux-tools#n84
- https://www.archlinux.org/packages/community/i686/x86_energy_perf_policy/

Usually I would package that myself for nixpkgs, but this case is a bit different because the code seems to be part of the linux kernel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10922
