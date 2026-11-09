From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cartero: request body text fields are broken
Date: Mon, 09 Nov 2026 21:56:00 +0000
Message-ID: <585720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585720
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109215600.wgzcL30-n6NOakodXS-jMzwMerVMRGqYbMzy9SHNo8g@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

There is no cursor and I cannot enter anything into the text fields for JSON, XML and raw request bodies.
I am running the latest version of cartero (26.0)

### Steps to reproduce

1. Open cartero
2. Switch to the body tab
3. Select JSON, XML or raw
4. Try to enter something

### Minimal reproducer

```nix

```

### Expected behaviour

It should work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.05 (Yarara), 26.05.20261015.26f4107`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/z7wljwvrnj7dxl6srjdg6zw4hdzlgqjz-source`

### Notify maintainers

@Aleksanaa @amerinor01 @0xErwin1 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585720
