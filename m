From: "OpenSourceAnarchist" <OpenSourceAnarchist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: intel/compute-runtime
Date: Thu, 20 Jun 2019 13:27:26 +0000
Message-ID: <63568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63568
X-GitHub-Login: OpenSourceAnarchist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

compute-runtime, also known as Intel NEO, is an updated OpenCL driver for Broadwell+ Intel processors. It is available here: https://github.com/intel/compute-runtime

Beignet and intel-ocl has been deprecated for all newer Intel processors (Broadwell+) in favor of compute-runtime. For legacy hardware, beignet is required.

For newer hardware, this package is a requirement for OpenCL functionality. For instance, Ice Lake processors will not be supported on beignet, but are fully supported by Intel NEO.

See the ebuild for https://packages.gentoo.org/packages/dev-libs/intel-neo and the PKGBUILD for https://www.archlinux.org/packages/community/x86_64/intel-compute-runtime/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63568
