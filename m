From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disallow aliases in release.nix
Date: Thu, 19 Jul 2018 20:09:52 +0000
Message-ID: <43827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43827
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This was reverted in d68322504a53d72eae29dca959936f544f54672a because apparently some aliases are still included (which weirdly were not picked up by ofBorg). Hopefully there are not many and we can revert d68322504a53d72eae29dca959936f544f54672a fairly soon (but it is not a huge priority).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43827
