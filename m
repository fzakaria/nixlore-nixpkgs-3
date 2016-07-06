From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bidirectional container access
Date: Wed, 06 Jul 2016 13:50:25 +0000
Message-ID: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more a feature request.

In my deployment I use containers as host slaves, and fill `/etc/hosts` with host and containers' hostnames in containers (so container can access other containers and host by their hostname).

Would be great, if this was a container configration option, and not manually crafted `/etc/hosts`.

Kind of DNS, but for containers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16754
