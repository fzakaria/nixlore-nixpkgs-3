From: "LeaderbotX400" <LeaderbotX400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unifi-endpoint: /usr/lib/UniFi-Endpoint/UIDSTD.Avalonia: No such file or directory
Date: Tue, 15 Dec 2026 16:23:36 +0000
Message-ID: <602839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602839
X-GitHub-Login: LeaderbotX400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

/nix/store/q609m561y1h931vp4n8yg60b282my35b-unifi-endpoint-1.1.7-28/bin/unifi-endpoint: line 2: /usr/lib/UniFi-Endpoint/UIDSTD.Avalonia: No such file or directory


### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs/nixos-unstable#unifi-endpoint --impure`

### Minimal reproducer

```nix
NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs/nixos-unstable#unifi-endpoint --impure
```

### Expected behaviour

Run the application

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/q609m561y1h931vp4n8yg60b282my35b-unifi-endpoint-1.1.7-28/bin/unifi-endpoint: line 2: /usr/lib/UniFi-Endpoint/UIDSTD.Avalonia: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.20261209.1a67909`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.25.0) 2.35.6`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/cyvx7idm91qhad6h2mj52c34i8xg3qvn-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/602839
