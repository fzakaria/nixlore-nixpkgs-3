From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-journald-gateway http response is empty
Date: Mon, 30 Jan 2017 08:58:10 +0000
Message-ID: <22288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22288
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`systemd-journald-gateway` http response is empty when it is enable thanks to its systemd module option `services.journald.enableHttpGateway`. However, it works when it is directly launched from command line with root account.

I used the `HEAD` of `nixpkgs/master`.

### Steps to reproduce
Enable `services.journald.enableHttpGateway` and `curl localhost:19531/browse`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22288
