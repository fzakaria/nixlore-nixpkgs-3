From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Certbot missing Option - Update to version 1.2.0
Date: Wed, 26 Feb 2020 22:46:25 +0000
Message-ID: <81145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81145
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Missing --dns-rfc2136-credentials option**

**To Reproduce**
certbot certonly --dns-rfc2136 --dns-rfc2136-credentials ...
**Expected behavior**
A working option.

Updating Certbot to version "1.2.0" should fix the problem. (Current version is 0.39.0)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81145
