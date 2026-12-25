From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_golink_1.0.0-unstable-2026-10-27_=E2=86=92_1.0.?= =?utf-8?q?0-unstable-2026-12-10?=
Date: Fri, 25 Dec 2026 16:18:39 +0000
Message-ID: <607279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607279
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Package name

golink

### Upstream version

(n/a)

### Nixpkgs version

1.0.0-unstable-2026-10-27

### Changelog

_No response_

### Additional context

Any version at or after https://github.com/tailscale/golink/commit/0ff811e2eb3b58bc1b687cd1dc4ae85909e157d8 includes a new enough version of the tailscale dependency for PQC handshakes.  Therefore I am not specifically asking for an update to the newest version (I am happy to leave it up to the maintainers to make the judgement there), just 'can we have any version that means that it will support PQC'.

This repository traditionally does not use version numbers and therefore it's very unclear when a release is 'safe' for updating to, since it's all just bare revision numbers.

### Notify maintainers

@fabaff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607279
