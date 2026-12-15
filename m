From: "limansky" <limansky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager-openconnect: incompatible with NM 1.58
Date: Tue, 15 Dec 2026 14:17:21 +0000
Message-ID: <602791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602791
X-GitHub-Login: limansky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

networkmanager-openconnect doesn't support private connections. This leads to inability to connect because of connection permissions. This is known, but upstream issue: https://gitlab.gnome.org/GNOME/NetworkManager-openconnect/-/merge_requests/88

In other ditstros provided patch is already applied (e.g Gentoo https://bugs.gentoo.org/984473).  

### Steps to reproduce

Install networkmanager with openconnect. Try to create connection. Connection doesn't work.

### Minimal reproducer

```nix

```

### Expected behaviour

openconnect connections should work via network manager plugin

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11.20261214.58ac2f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/pq1cfy9q5cwsa1k02jmvab13cqsv8pr1-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602791
