From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glamor doesn't work
Date: Tue, 29 Mar 2016 05:55:49 +0000
Message-ID: <14286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14286
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS. Xorg with "useGlamor = true" but it doesn't work.

Full Xorg log: https://gist.githubusercontent.com/anonymous/7b1058a5d83c7b63743d/raw/b41b78adbc0000e8d31a96d9bc1c7dcdf6b2977d/X.0.log

Relevant bit:

```
[     5.485] (II) "glx" will be loaded by default.
[     5.485] (II) LoadModule: "dri2"
[     5.485] (II) Module "dri2" already built-in
[     5.485] (II) LoadModule: "glamoregl"
[     5.488] (WW) Warning, couldn't open module glamoregl
[     5.488] (II) UnloadModule: "glamoregl"
[     5.488] (II) Unloading glamoregl
[     5.488] (EE) Failed to load module "glamoregl" (module does not exist, 0)
[     5.488] (II) LoadModule: "glx"
[     5.488] (II) Loading /nix/store/11z579gdckk3mlh3hnk5845vyky3ln71-xorg-server-1.17.4/lib/xorg/modules/extensions/libglx.so
[     5.497] (II) Module glx: vendor="X.Org Foundation"
[     5.497]    compiled for 1.17.4, module version = 1.0.0
[     5.497]    ABI class: X.Org Server Extension, version 9.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14286
