From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] praat: 5417 -> 5.4.17
Date: Tue, 15 Dec 2015 03:02:04 +0000
Message-ID: <11727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11727
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix http://hydra.nixos.org/build/28735657/nixlog/5
Building fine on local machine.

Details:
- upstream moved [source to github](http://www.fon.hum.uva.nl/praat/download_sources.html)
- versioning scheme of the archive has changed from `XXXX` to `X.Y.Z`

Side notes:
- Upstream has newer versions up to [6.0.08](https://github.com/praat/praat/releases/tag/v6.0.08) available

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11727
base-commit: 29ab5c3b9c176bef496d33510499622f445783bf
