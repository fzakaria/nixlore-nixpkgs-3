From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: mkldnn
Date: Tue, 03 Sep 2019 02:18:42 +0000
Message-ID: <67982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67982
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Package request: mkldnn**

Discovered by @wavewave and @tscholak while working on https://github.com/hasktorch/hasktorch/pull/162.

mkldnn is used by hasktorch, as well as pytorch, mxnet, tensorflow (I think), etc. These library files are not found in `mkl` derivation and are open-source.

When introduced it would be nice if this library could be added to the `nativeBuildInputs` of pytorch : )

**Metadata: mkldnn**

* homepage URL: https://intel.github.io/mkl-dnn/dev_guide_transition_to_dnnl.html
* source URL: https://github.com/intel/mkl-dnn
* license: apache-2.0
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67982
