From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aqemu: does not work with current kvm with network
Date: Fri, 29 Nov 2019 14:45:46 +0000
Message-ID: <74638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74638
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
aqemu does not work with current kvm-versions, if you want to include networking.

Reason: aqemu always uses the obsolete/removed parameter "vlan", which causes kvm to exit.

Since there is no newer upstream version of aqemu:
- this should be patched,
- or aqemu should be removed from nixpkgs

**Metadata**
aqemu 0.9.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74638
