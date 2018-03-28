From: "theNerd247" <theNerd247@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HTML Reports Still Broken For Gnucash26
Date: Wed, 28 Mar 2018 05:36:17 +0000
Message-ID: <37962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37962
X-GitHub-Login: theNerd247
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Generating reports in gnucash are still broken. I'm working from commit 8cbf295b6c1d33fded6a78c7665f980bc2bb72d4 and in `pkgs/applications/office/gnucash/2.6.nix` it states that HTML reports are currently broken. A git-blame shows this has been there since 2015 (not sure how accurate that is). Is there anything I can do to fix this?

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.79, NixOS, 18.03.git.6390a93 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(noah): `""`
 - channels(root): `""`
 - nixpkgs: `/home/noah/src/com/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37962
