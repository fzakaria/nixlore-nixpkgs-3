From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yubico U2F
Date: Tue, 13 Oct 2015 23:16:25 +0000
Message-ID: <10382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10382
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos 16.03 (but 15 as well).

The manual says to put keys in ~/.yubico/u2f_keys. That's not actually true. Keys for pam-u2f should be put in ~/.config/Yubico/u2f_keys. The file specified in the docs is for other module probably or older version (not sure).

Would be nice also to add custom params to pam module (as "cue" which tells the user to touch the key).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10382
