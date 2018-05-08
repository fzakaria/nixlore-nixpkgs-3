From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update libical to 3.0
Date: Tue, 08 May 2018 01:25:20 +0000
Message-ID: <40156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New release of [libical](https://github.com/libical/libical) has been available for a while. It is not API compatible, see the [changes](https://github.com/libical/libical/releases), so we might need to keep the old package for a while, or find patches for dependent packages:

* gnome3.california: https://src.fedoraproject.org/rpms/california/blob/2af9a6a1b67b53f3fca1472c5350dc11a1acf28f/f/california-0.4.0-libical-3.0.patch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40156
