From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdadm services are missing
Date: Sun, 19 Nov 2017 21:39:49 +0000
Message-ID: <31840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31840
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
mdadm comes with a few systemd services, in particular one for running "mdadm --monitor --scan" (email you in case something happens to the RAID array). We should have those services in NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31840
