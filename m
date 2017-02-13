From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cjdns: stop writing passwords into the Store
Date: Mon, 13 Feb 2017 23:15:59 +0000
Message-ID: <22768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22768
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/18881#issuecomment-279254816

I had always thought these were in fact some sort of hashed value, but I was incorrect.
We ought to treat all passwords in the same manner as the admin password and private
key.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22768
