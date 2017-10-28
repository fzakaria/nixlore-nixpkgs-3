From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kismet:missing kismet_capture binary
Date: Sat, 28 Oct 2017 09:50:36 +0000
Message-ID: <30885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30885
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
the package kismet is included,but the kismet_capture binary is not included
It should also be setuid

### Steps to reproduce

1. Install kismet
2. Run `kismet` on the command line



## Technical details

* System: 18.03pre118381.4068703502 (Impala)
* Nix version:nix-env (Nix) 1.12pre5663_c7af84ce
* Nixpkgs version:18.03pre118381.4068703502
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30885
