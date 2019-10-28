From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lack of aarch64 builders is blocking nixos-unstable channel
Date: Mon, 28 Oct 2019 11:52:14 +0000
Message-ID: <72159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72159
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Lack of aarch64 builders is blocking `nixos-unstable` channel.

The aarch64 capacity has changed and cannot keep up with Linux/Darwin builders. The `nixos-unstable` channel is waiting 4 days already for certain aarch64 builds. This is an issue because it further reduces the speed at which we can distribute security updates.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72159
