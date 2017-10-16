From: "ibor" <ibor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.csv - download link invalid (17.09)
Date: Mon, 16 Oct 2017 15:46:43 +0000
Message-ID: <30476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30476
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.csv-1.7 in nixos-17.09 cannot be installed due to a deprecated source URL.
I could not find a valid download URL for 1.7, but 2.0 (which is in unstable) works fine.
Should this be bumped?

### Steps to reproduce
nix-shell -p ocamlPackages.csv -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-17.09.tar.gz

[...]
trying https://math.umons.ac.be/anum/software/csv/csv-1.7.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
[...]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30476
