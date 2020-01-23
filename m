From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redshift has no effect after logout/re-login
Date: Thu, 23 Jan 2020 10:01:15 +0000
Message-ID: <78350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78350
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use KDE Plasma (may be unrelated to the desktop environment though) and redshift. But after I logout and re-login there is no visible "redshift" effect anymore. If I run `systemctl --user status redshift.service` (after I logged in again) it says that it is working just fine. I have to do `systemctl --user restart redshift.service` to bring the redshift effect back. It would be good if I did not have to do that.

Steps to reproduce the behavior:
1. Setup Plasma with redshift.
2. Logout from a sesssion.
3. Login again.
4. Observe that the redshift effect is not visible.

**Expected behavior**

Redshift effect should still be there.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.96, NixOS, 19.09.git.d126556 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6895_84de821`
 - channels(mark): `"nixos-18.09.2337.5d972dd2c94"`
 - channels(root): `"nixos-19.03.173651.ca6b6595392"`
 - nixpkgs: `/home/mark/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78350
