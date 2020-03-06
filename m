From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: phpfpm.pools.<name>.socket path not clear
Date: Fri, 06 Mar 2020 15:32:36 +0000
Message-ID: <81908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81908
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The description of `services.phpfpm.pools.<name>.socket` is:

>Path to the unix socket file on which to accept FastCGI requests.
This option is read-only and managed by NixOS.

So i can't set it. But how can i figure out how the socket path is now?

Please add an example to the description!

**To Reproduce**
Steps to reproduce the behavior:
1. See option desciption https://nixos.org/nixos/options.html#fpm

**Expected behavior**
Useful description.

**Metadata**
same in 19.09 and 20.03

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.phpfpm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81908
