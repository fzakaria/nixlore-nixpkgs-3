From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bumblebee does not switch opencl drivers
Date: Sun, 12 Nov 2017 12:40:25 +0000
Message-ID: <31558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31558
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I use bumblebee with nvidia driver, I cannot use opencl using optirun. The opencl interface is not found. 


### Steps to reproduce
- enable bumblebee
- run 
`optirun hashcat -I`
- no opencl interface is found


## Technical details
System: 18.03pre120031.7ebacd1a43 (Impala)
Nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03pre120031.7ebacd1a43"
Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31558
