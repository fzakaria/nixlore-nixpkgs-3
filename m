From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use nixos.pool.ntp.org instead of pool.ntp.org per default
Date: Tue, 04 Nov 2014 03:23:50 +0000
Message-ID: <4824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4824
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [vendor documentation](http://www.pool.ntp.org/en/vendors.html) states:

> Only use the pool.ntp.org hostnames designated to you (typically {0,1,2,3}.{vendor}.pool.ntp.org)

I have just applied for a `nixos` vendor zone, so we can switch to it for our upcoming stable release.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4824
