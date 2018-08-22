From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: container DNS config broken on update
Date: Wed, 22 Aug 2018 01:37:25 +0000
Message-ID: <45450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45450
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using 18.03 channel I have a container which worked fine initially. After an update DNS resolution broke in the container, and it could be seen that resolv.conf did not match the host and did not contain a valid DNS server.

### Steps to reproduce

Run a container with host networking.
Update system configuration.
Find resolv.conf is incorrect.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45450
