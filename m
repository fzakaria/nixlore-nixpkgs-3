From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open questions regarding security fixes
Date: Wed, 13 Nov 2019 14:01:35 +0000
Message-ID: <73342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73342
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/72290 added a section on submitting security fixes. There are however still open questions or things that should be done:

- [x] How about version numbers prefixed to CVE? https://github.com/NixOS/nixpkgs/pull/72076
- [ ] How about patches that partially resolve a CVE? https://discourse.nixos.org/t/nixpkgs-update-partners-with-serokell-and-nlnet-to-add-cve-reporting/3577/18
- [ ] Mention security reports and their way of working as well as vulnix 
- [ ] Mention https://nixos.org/nixos/security.html
- [x] how to name a single patch fixing multiple CVEs ? [[A](https://github.com/NixOS/nixpkgs/blob/62fbcea807032df1b8ae4861c8904e760db6fbe5/pkgs/development/libraries/audiofile/default.nix#L48)] or [[B](https://github.com/NixOS/nixpkgs/blob/62fbcea807032df1b8ae4861c8904e760db6fbe5/pkgs/development/libraries/t1lib/default.nix#L14)] or [[C](https://github.com/NixOS/nixpkgs/blob/62fbcea807032df1b8ae4861c8904e760db6fbe5/pkgs/development/libraries/wavpack/default.nix#L24)]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73342
