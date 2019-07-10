From: "htgoebel" <htgoebel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AnonIp - Anonymize IP addresses in log files
Date: Wed, 10 Jul 2019 13:32:17 +0000
Message-ID: <64573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64573
X-GitHub-Login: htgoebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please package Anonip, a tool to anonymize IP addresses in log files.

It is a simple Python application without any requirements. All required information can be found in he [guix package description for AnonIP](https://git.savannah.gnu.org/cgit/guix.git/commit/?id=582de58c69bd46385196e26434951e1e2d5f32f2).

##### Description:
Anonip masks the last bits of IPv4 and IPv6 addresses in log files. That way most of the relevant information is preserved, while the IP address does not match a particular individuum anymore.

Depending on your Web server, the log entries may be piped to Anonip directly or via a FIFO (named pipe). Thus the unmasked IP addresses will never be written to any file.

It's also possible to rewrite existing log files.

Anonip can also be uses as a Python module in your own Python application.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64573
