From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox images have wrong time
Date: Sun, 06 May 2018 00:41:34 +0000
Message-ID: <40019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40019
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The guest additions should in theory sync the guest & host times. Right now that is not happening correctly & all VirtualBox images default to 12AM.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40019
