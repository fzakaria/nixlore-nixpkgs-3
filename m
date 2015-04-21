From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkd not obtaining DHCP
Date: Tue, 21 Apr 2015 20:29:05 +0000
Message-ID: <7505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7505
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we still have a problem with `networkd`. I had a chance to check out the last change to it, and as it turns out it won't obtain an IP address. The unit itself is running, but that's it. Rolling back to before 56f66dad97758a049f8f05e734cf41d936f7b476 and f8dbe5f376978947067283c6d03087d7948c50de works.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7505
