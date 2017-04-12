From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smokeping service: restart on-failure
Date: Wed, 12 Apr 2017 13:25:19 +0000
Message-ID: <24843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24843
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Sometimes the smokeping service might terminate unexpectedly. This change ensures that it is restarted to avoid gaps in the monitoring.

###### Things done

- [x] Tested service with simulated errors
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24843
base-commit: 5f05792417a41724cf31085a5390861e2131b65c
