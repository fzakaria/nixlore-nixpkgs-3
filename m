From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation way of Nix package manager is broken without backward compatibility
Date: Wed, 11 Mar 2020 11:41:43 +0000
Message-ID: <82318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82318
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

https://nixos.org/nix/install is now redirecting and require to use `-L` for curl.

Even if a command is already updated on nixos.org, **it breaks a lot of scripts** and all third-party manuals (yet also official manual).

**To Reproduce**

```
user@local ~ $ curl https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100    61  100    61    0     0     71      0 --:--:-- --:--:-- --:--:--    71
sh: line 1: Redirecting: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82318
