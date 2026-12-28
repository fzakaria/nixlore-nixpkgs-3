From: "manojmanivannan" <manojmanivannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tailremote: init at 2.5.1
Date: Mon, 28 Dec 2026 19:12:41 +0000
Message-ID: <608618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608618
X-GitHub-Login: manojmanivannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228191241.KExBxDPlG3ABwjBvJOc9DX0grIZpdfTYXiVER1CG6l4@z>

Adds tailremote 2.5.1, a native Wayland remote desktop host that streams over
WebRTC via Tailscale or LAN. Built from upstream's CMake project; installs the
web UI, a systemd user unit and a desktop entry.

Things done:
- [x] Follows CONTRIBUTING.md and the automation/AI policy.
- [x] Built on x86_64-linux.
- [x] Basic functionality tested: --version, --help, and headless Hub render.
- [x] Tested connection from macos tailremote client
- [ ] nixpkgs-review not run.

AI assistance: Claude Code (deepseek-v4.1-flash) was used to draft this
package; the submitter reviewed and tested it. Commits carry an Assisted-by
trailer.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Reviewed by Human

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608618
base-commit: be060dfaf3b33c39b83b18f2cac84a008e134783
