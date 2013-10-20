From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incrise download timeout
Date: Sun, 20 Oct 2013 22:42:41 +0000
Message-ID: <1100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1100
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we incrise default download timeout in fetchurl to 30s? Some servers are really slow, so for example packages like logstash times out.
The other option would be to have an option to specify timeout in fetchurl, without having to set environment variable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1100
