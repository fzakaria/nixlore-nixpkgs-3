From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2016-2779: util-linux -> su/runuser
Date: Sun, 02 Oct 2016 20:51:19 +0000
Message-ID: <19174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19174
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
- runuser tty hijacking via TIOCSTI ioctl
- https://security-tracker.debian.org/tracker/CVE-2016-2779
- affects unstable, 16.03, 16.09

[Workaround provided by upstream](https://git.kernel.org/cgit/utils/util-linux/util-linux.git/commit/?id=8e4925016875c6a4f2ab4f833ba66f0fc57396a2)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19174
