From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installation of cudatoolkit-5.5.22 failed
Date: Mon, 14 Apr 2014 09:30:32 +0000
Message-ID: <2252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2252
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

collision between /nix/store/wfqf3j7pk0nrbd3bkxpadhzwd6yzsq5p-cudatoolkit-5.5.22/tools/CUDA_Occupancy_Calculator.xls and /nix/store/3ldxmlj3nschh0k2n29vsbpmr38sap52-cudatoolkit-5.5.22-sdk/tools/CUDA_Occupancy_Calculator.xls; use nix-env --set-flag priority NUMBER PKGNAME to change the priority of one of the conflicting packages

Can't solve this with "nix-env --set-flag priority NUMBER PKGNAME" because the packages are not installed and both are part of package cudatoolkit-5.5.22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2252
