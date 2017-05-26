From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add per-user services
Date: Fri, 26 May 2017 15:22:20 +0000
Message-ID: <26128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26128
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently all systemd user services defined by `systemd.user.services` are activated for all users.

It would be cool if we could toggle user services on a per-user basis.

See improvements on user services in #26094 and per-user packages support from #25712.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26128
