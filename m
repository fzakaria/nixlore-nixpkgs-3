From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Adds a service for haveged, the entropy daemon
Date: Fri, 17 Jan 2014 11:24:00 +0000
Message-ID: <1536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1536
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes configuration option for the threshold beneath which to refill
the entropy pool - defaults to 1024 bits as this is the number used in
other distro's existing service files (that I looked at).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1536
base-commit: 0915582af9c8d7d38cc8a6cfa33c95cb15022be8
