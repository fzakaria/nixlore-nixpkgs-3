From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma's Breeze icon theme does not work in some applications
Date: Sat, 31 Oct 2015 17:24:52 +0000
Message-ID: <10758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10758
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Plasma's new Breeze icon theme selected, some applications have missing icons. Applications with custom icons seem to be affected the most, but some applications are also missing theme icons. The missing icons _are_ present on the system, but they are not displayed. Which icons are missing seems to vary at random. The default Oxygen icon theme does not have this problem.

Affects Plasma 5.4.2.

Waiting for #10731.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10758
