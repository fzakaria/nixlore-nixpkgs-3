From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pyaudio: 0.2.4 -> 0.2.9
Date: Wed, 13 Jan 2016 10:45:32 +0000
Message-ID: <12355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12355
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update python-pyaudio to the latest version.
buildPythonPackage is now used instead of mkDerivation.

pyaudio does not have an automated test suite but there are some examples which I tested.

I hope I didn't break the darwin build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12355
base-commit: 6ea56a46fb9a8eed9acd9e341cf2ae1c90d52944
