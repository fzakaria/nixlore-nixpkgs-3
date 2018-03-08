From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bibutils: 5.6 -> 6.2
Date: Thu, 08 Mar 2018 02:42:11 +0000
Message-ID: <36474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36474
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/bib2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/bib2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/bib2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/bib2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/bib2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/bib2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/biblatex2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/biblatex2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/biblatex2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/biblatex2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/biblatex2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/biblatex2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/copac2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/copac2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/copac2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/copac2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/copac2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/copac2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/end2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/end2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/end2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/end2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/end2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/end2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/endx2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/endx2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/endx2xml help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/endx2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/endx2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/endx2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/endx2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/isi2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/isi2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/isi2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/isi2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/isi2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/isi2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/med2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/med2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/med2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/med2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/med2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/med2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/nbib2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/nbib2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/nbib2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/nbib2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/nbib2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/nbib2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ris2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ris2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ris2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ris2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ris2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ris2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ebi2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ebi2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ebi2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ebi2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ebi2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/ebi2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/wordbib2xml -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/wordbib2xml --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/wordbib2xml -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/wordbib2xml --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/wordbib2xml -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/wordbib2xml --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ads -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ads --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ads -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ads --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ads -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ads --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2bib -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2bib --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2bib -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2bib --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2bib -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2bib --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2end -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2end --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2end -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2end --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2end -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2end --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2isi -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2isi --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2isi -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2isi --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2isi -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2isi --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ris -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ris --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ris -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ris --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ris -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2ris --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2wordbib -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2wordbib --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2wordbib -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2wordbib --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2wordbib -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/xml2wordbib --help` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/modsclean -h` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/modsclean --help` got 0 exit code
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/modsclean -v` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/modsclean --version` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/modsclean -h` and found version 6.2
- ran `/nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2/bin/modsclean --help` and found version 6.2
- found 6.2 with grep in /nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2
- found 6.2 in filename of file in /nix/store/9ara0dz7v6alr1rxwqi3ikxd45xzsk8s-bibutils-6.2

cc @garrison

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36474
base-commit: 05412c95da24b1f6eada4f260eca0bd6dc83c8c2
