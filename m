From: "BlitDev" <BlitDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_gnupg=5F25=5Fexperimental_2.5.24_=E2=86=92_2.5.?= =?utf-8?q?25?=
Date: Mon, 14 Dec 2026 16:28:46 +0000
Message-ID: <602381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602381
X-GitHub-Login: BlitDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214162846.0tJMDgZu3ybPMNOwPYOYnBh9GW5eSmja4EzG7efFUww@z>

### Nixpkgs version

- Unstable (27.05)

### Package name

gnupg_25_experimental

### Upstream version

2.5.25

### Nixpkgs version

2.5.24

### Changelog

https://github.com/gpg/gnupg/blob/master/NEWS

### Additional context

#515601 @OneDeuxTriSeiGo 

Why it would be great to have this update:
1. It adds support for ML-DSA PQC signatures
2. It also greatly improves smart card support (YubiKey, Nitrokey, etc.) by allowing storage of RSA-4096 keys in the PIV applet (for cryptographic diversity in manual hybrid setups, like P-521 + RSA-4096)
3. And some security fixes including fix of unencrypted ML-KEM key material storage

Also, since this package is marked as experimental anyway, I think it would make sense to backport it to 26.11 (if there are no conflicts with NixOS options)

### Notify maintainers

@fpletz @stigtsp @dstremur @balsoft @andir @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/602381
