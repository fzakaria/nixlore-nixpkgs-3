From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: renovate
Date: Thu, 24 Dec 2026 09:49:03 +0000
Message-ID: <606833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606833
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs/1b133afd5a9591a561795907161fd8448cc75422#renovate`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/358354445

### Relevant log output

```console
error: output '/nix/store/z12027ljqjxw9zcmppl327bmyq2hjd61-renovate-45.39.3' is not allowed to refer to the following paths:
         /nix/store/q2wgv6lhpi150dfx867gvjcb2fzqrmi5-nodejs-slim-26.15.1
```

### Additional context

Same update included the default nodejs update to 26 LTS

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 27.05 (Axolotl), 27.05.20261221.4490c38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.1`
 - nixpkgs: `/nix/store/zvpl9f14rn4jjbxvaw61l9cc96130gy0-source`

### Notify maintainers

@nycodeghg @natsukium

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606833
