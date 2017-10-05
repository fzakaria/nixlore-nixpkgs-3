From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go builders build in parallel even if you don't ask for parallel builds
Date: Thu, 05 Oct 2017 22:18:39 +0000
Message-ID: <30140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30140
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least with `pkgs.keybase`, I see it calling GNU parallel with 8 jobs even though I didn't pass in `--cores 8`. Git hash is recent master at dd9a4737636e818bc08077dd49a54a0da8bd0cea.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30140
