From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dante: client not built with preloading support.
Date: Mon, 18 Nov 2019 17:00:05 +0000
Message-ID: <73697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73697
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Running the `socksify` binary from the [dante](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/dante/default.nix) package produces the following error message:

`socksify: error: dante client not built with preloading support.`

**To Reproduce**

1. `nix run nixpkgs.dante -c socksify`

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(me): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/yhwija7420fay3zmqskmywbnyr143221-nixpkgs`

Maintainer information:
```yaml
attribute:
- dante
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73697
