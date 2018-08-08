From: "tinydylan" <tinydylan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Ansible 2.6
Date: Wed, 08 Aug 2018 06:27:39 +0000
Message-ID: <44674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44674
X-GitHub-Login: tinydylan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Ansible 2.6 exists. Suggest adding nixpkgs.ansible_2_6


### Steps to reproduce

$ nix-env -qaP | grep ansible
nixpkgs.ansible_2_4                                                      python2.7-ansible-2.4.4.0
nixpkgs.ansible                                                          python2.7-ansible-2.5.2
nixpkgs.ansible2                                                         python2.7-ansible-2.5.2
nixpkgs.ansible_2_5                                                      python2.7-ansible-2.5.2
nixpkgs.ansible-lint                                                     python2.7-ansible-lint-3.4.20


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.9-200.fc28.x86_64, Fedora, 28 (Twenty Eight)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(dylan): `"nixpkgs-18.09pre147700.03e47c388ac"`
 - nixpkgs: `/home/dylan/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44674
