From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [haskellPackages] pandoc-crossref updated to v0.3.3.0, when it shouldn't be
Date: Thu, 04 Oct 2018 16:44:35 +0000
Message-ID: <47872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47872
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Author of pandoc-crossref here.

Not sure why, but apparently pandoc-crossref was updated to v0.3.3.0, while pandoc is still sitting at 2.2.1. pandoc-crossref v0.3.3.0 explicitly requires pandoc v2.3. Hence, building pandoc-crossref is imposible atm.

So... what's going on here? Catastrophic constraint solver failure? Or is there no constraint solver at all?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47872
