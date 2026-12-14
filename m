From: "jarek083" <jarek083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_kilo_7.8.27_=E2=86=92_7.8.40?=
Date: Mon, 14 Dec 2026 06:32:00 +0000
Message-ID: <602214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602214
X-GitHub-Login: jarek083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Package name

kilo

### Upstream version

7.8.40

### Nixpkgs version

7.8.27

### Changelog

_No response_

### Additional context

still seems to fail to build on hydra:
```
+$ hydra-check kilo
Build Status for kilo.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/kilo.x86_64-linux
✖ (Output size limit exceeded)  kilo-7.8.27  2026-12-12  https://hydra.nixos.org/build/357025330
✖ (Output size limit exceeded)  kilo-7.8.27  2026-12-07  https://hydra.nixos.org/build/356730308
✖ (Output size limit exceeded)  kilo-7.8.27  2026-12-06  https://hydra.nixos.org/build/356711980
✖ (Failed)                      kilo-7.3.40  2026-09-12  https://hydra.nixos.org/build/345288039
✖ (Failed)                      kilo-7.3.40  2026-09-04  https://hydra.nixos.org/build/344296498
✖ (Failed)                      kilo-7.3.40  2026-08-27  https://hydra.nixos.org/build/343523514
✖ (Failed)                      kilo-7.3.40  2026-08-16  https://hydra.nixos.org/build/342420861
✖ (Failed)                      kilo-7.3.40  2026-08-14  https://hydra.nixos.org/build/342205548
✖ (Failed)                      kilo-7.3.40  2026-08-13  https://hydra.nixos.org/build/341922627
✖ (Failed)                      kilo-7.3.40  2026-08-12  https://hydra.nixos.org/build/341765298
```

### Notify maintainers

@xiaoxiangmoe 

\+ @Malpiszonekx4
\+ @pbsds

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602214
