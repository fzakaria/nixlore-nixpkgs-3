From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdadm udev rules have references to /usr/bin
Date: Sun, 31 Jan 2016 14:18:43 +0000
Message-ID: <12722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12722
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this on udev rules build:

```
Consider fixing the following udev rules:
/nix/store/pkam1pax1b46n2bzn3axkd3zi158a7fn-mdadm-3.3.4/lib/udev/rules.d/63-md-raid-arrays.rules
/nix/store/pkam1pax1b46n2bzn3axkd3zi158a7fn-mdadm-3.3.4/lib/udev/rules.d/64-md-raid-assembly.rules
```

I'm wary of touching these because I don't have an mdraid system to test.

cc @aszlig @wkennington (people who updated the package recently)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12722
