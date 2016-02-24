From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] config.security.oath: new module
Date: Wed, 24 Feb 2016 21:52:16 +0000
Message-ID: <13434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13434
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested.
- [x] Built on platform(s): x86_64_linux.
- [ ] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Add a module to make options to pam_oath module configurable.
These are:
-  window - number of OTPs to check
- digits - length of the OTP (adds support for two-factor auth)
- usersfile - filename to store OATH credentials in

The OATH line in the PAM session section is not needed by OATH. I therefore dropped it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13434
base-commit: c2ce61c78f5479c15cd540f80ed463789f68125a
