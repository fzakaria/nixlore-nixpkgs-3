From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to auto-mount drive as user, not root?
Date: Fri, 15 Feb 2019 08:32:16 +0000
Message-ID: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Followed NixOS Manual's [instructions for mounting drives](https://nixos.org/nixos/manual/index.html#ch-file-systems).

My config:
```
  fileSystems."/drives/Windows" =
  {
    device = "/dev/disk/by-uuid/0C2C937A2C935E10";
  };
```

The drives are mounted as root and inaccessible as a user, and the manual does not tell how to change this default behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55807
