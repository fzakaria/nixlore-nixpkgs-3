From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: python2 -> python3
Date: Tue, 07 May 2019 18:57:46 +0000
Message-ID: <61100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61100
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

I wasn't thrilled to see python2 in my system's runtime closure, so I fixed its only reference.

[Also python2 is almost dead.](https://pythonclock.org/)

I ran all the NixOS tests for Virtualbox on x86_64-linux, and they all passed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61100
base-commit: 05d6273357a659c961046905ae8e6a18618be858
