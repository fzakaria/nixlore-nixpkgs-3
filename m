From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluez doesn't build gatttool anymore
Date: Mon, 18 Sep 2017 21:05:58 +0000
Message-ID: <29542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29542
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the bluez upgrade dadb16a57f6b13393d5f34d0e009ec0c2e50079b for #29289, gatttool isn't built by default anymore.

We should try to find out why and install it again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29542
