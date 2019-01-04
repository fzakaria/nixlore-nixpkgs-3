From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move wayland compositors in a separate module
Date: Fri, 04 Jan 2019 09:48:58 +0000
Message-ID: <53394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53394
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, `services.wayland.*`. Right now they all live in `programs.*` and thus are harder to discover.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53394
