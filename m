From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-x11: add nvidia-uvm module which is necessary for blender GPU support
Date: Thu, 01 May 2014 14:43:53 +0000
Message-ID: <2465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2465
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added nvidia-uvm.ko, the NVIDIA Unified Memory kernel module, to the NVIDIA Linux driver package. This kernel module provides support for the new Unified Memory feature in an upcoming CUDA release.

http://www.nvidia.com/Download/driverResults.aspx/69372/en-us

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2465
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
