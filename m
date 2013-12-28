From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update python libraries so ipython3 works
Date: Sat, 28 Dec 2013 07:50:48 +0000
Message-ID: <1415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1415
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipython3 was currently unable to be built due to dateutil and matplotlib not building correctly under python3.
This set of patches updates dependencies for ipython3 as well as updates python from 3.3.2 -> 3.3.3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1415
base-commit: 5331088ba14231d09f2f0dacf32213684d79d953
