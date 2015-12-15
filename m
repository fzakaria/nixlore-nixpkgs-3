From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logkeys: 5ef6b0dcb9e3 -> 2015-11-10
Date: Tue, 15 Dec 2015 01:55:12 +0000
Message-ID: <11726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11726
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix http://hydra.nixos.org/build/28536888#tabs-buildsteps
Building fine on local machine with current master.

Details
The rev of the derivation was not available in the [upstream repo](https://github.com/kernc/logkeys/commits/master), I updated to what seemed the new and stable one.

@offline can you check if this new `logkeys` version work as intended?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11726
base-commit: 0fbe4bb21ca1970144db6915b87acaeb01ade045
