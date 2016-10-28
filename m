From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia X11 drivers: long and short lived branch
Date: Fri, 28 Oct 2016 18:12:25 +0000
Message-ID: <19955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19955
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We currently have several official nvidia drivers: `nvidia`, `nvidiaBeta`, and a bunch of `nvidiaLegacyXXX`. 
The default driver (`nvidia`) corresponds to the long-lived branch. Should this one always correspond to the long-lived branch, or can it be the short-lived one as well?

The reason I am asking is that I'm currently using the short-lived branch because it solves a bunch of artifacts.

cc @vcunat 

Overview of drivers http://www.nvidia.com/object/unix.html
Beta drivers: http://www.nvidia.com/Download/Find.aspx?lang=en-us

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19955
