From: "fiso64" <fiso64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_sockseek_3.1.0_=E2=86=92_4.1.0?=
Date: Tue, 29 Dec 2026 15:54:49 +0000
Message-ID: <608983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608983
X-GitHub-Login: fiso64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Package name

sockseek

### Upstream version

4.1.0

### Nixpkgs version

3.1.0

### Changelog

https://github.com/fiso64/sockseek/releases/tag/v4.1.0

### Additional context

Sockseek has changed significantly in version 4.0 and in particular requires .NET 11 and npm for the web interface now, so the updater bot will not work. 

Version 4.1.0 includes important security fixes ([GHSA-6c29-673v-cj7r](https://github.com/fiso64/sockseek/security/advisories/GHSA-6c29-673v-cj7r) and [GHSA-7v7v-4ffc-6xj4](https://github.com/fiso64/sockseek/security/advisories/GHSA-7v7v-4ffc-6xj4), among others),  which affect any version ≤ 4.0.0, so updating is recommended.

P.S.: I'm the author of sockseek. The repo has [nix/package.nix](https://github.com/fiso64/sockseek/blob/latest/nix/package.nix) which can serve as a reference. The nixpkgs package needs  `-p:SkipNixSettingsGeneration=true` when building. 

### Notify maintainers

@KFearsoff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608983
