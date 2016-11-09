From: "wandernauta" <wandernauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install google-fonts: hash mismatch
Date: Wed, 09 Nov 2016 18:22:20 +0000
Message-ID: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282
X-GitHub-Login: wandernauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to install `google-fonts`, the installation fails with a hash mismatch:

    output path ‘/nix/store/n39mbp5nbw8vmrsnhgc2m7sk1p152qn9-google-fonts’ has r:sha256 hash ‘09r9yn95p76symvmanqbwd3zbwai9aiflrdrfjnz9yr2cbnn577r’ when ‘0q03gg0sh2mljlbmhamnxz28d13znh9dzca84p554s7pwg6z4wca’ was expected

### Steps to reproduce

    nix-env -i google-fonts

## Technical details

My system is as follows:

* System: 16.09.975.1e1112e (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.975.1e1112e"

However, the same error appears on other systems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20282
