From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: fix link-local ip addresses
Date: Fri, 26 Feb 2016 02:35:37 +0000
Message-ID: <13471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13471
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetworkManager needs an additional avahi-user to use link-local
IPv4 (and probably IPv6) addresses. avahi-autoipd also needs to be
patched to the right path.

fixes https://github.com/NixOS/nixpkgs/issues/8824#issuecomment-121521907

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13471
base-commit: b9db67d8e255d86ea70e4015f4bf08e9c45ec99a
