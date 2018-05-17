From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is it possible to revive rpm-14.3 alongside rpm-14.4
Date: Thu, 17 May 2018 15:20:07 +0000
Message-ID: <40683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40683
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


We are building an rpm package that requires rpm. The build succeed and the binaries execute correctly on 17.09. after upgrading to 18.03 the binaries are no longer able to excecute due to a missing header in the librpm-so.8  which is part of rpm-14.4
Is it possible to revive rpm-14.3 (which include librpm.so.7) alongside the latest one. 
If not is there any workaround for that.
I also tried to package rpm-14.3 locally but it also requires dependencies that got upgraded.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40683
