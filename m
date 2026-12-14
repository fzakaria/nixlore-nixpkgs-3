From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: home-assistant: 2026.11.3 -> 2026.12.2
Date: Mon, 14 Dec 2026 17:02:30 +0000
Message-ID: <602397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602397
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214170230.ampCB3oah5F_4kNYCWLrcWuxNumCMXmFiBSRaNabvL8@z>

### Nixpkgs version

- Stable (26.11)

### Package name

home-assistant

### Upstream version

2026.12.2

### Nixpkgs version

2026.11.3

### Changelog

https://www.home-assistant.io/blog/2026/12/11/critical-security-update-in-home-assistant-2026-12-2/

### Additional context

# Situation

Currently 2026.12.2 has been updated in unstable but it is not backported to 26.11 (current stable release) and instead the library with the CVE is fixed in:

https://github.com/NixOS/nixpkgs/pull/600461

with a backport to stable with:

https://github.com/NixOS/nixpkgs/pull/601514

# Issue

The Remote feature of Nabu Casa checks if the version of Home Assistant is 2026.12.1 or older and blocks access until it is updated to 2026.12.2 or newer. To fix this https://github.com/NixOS/nixpkgs/pull/600547 would need to be backported. 

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/602397
