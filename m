From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When and why did NixOS stop keeping the booted-system bootable?
Date: Tue, 21 Mar 2017 10:49:05 +0000
Message-ID: <24158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24158
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note that at [one point][1], NixOS apparently prevented
garbage-collection from causing the system profile corresponding to
`/run/booted-system` — a known-bootable system generation — to be
removed from the list of system generations presented to the user from
which to choose on boot.

As I note that NixOS no longer seems to do this, and I've failed to
find any seemingly relevant issues between the aforelinked one and the
present, I'd like to ask: when and why did NixOS stop keeping the
last-booted system generation available for booting?

[1]: <https://github.com/NixOS/nixpkgs/issues/6175>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24158
