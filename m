From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bluez-alsa: init at 1.3.1
Date: Sun, 23 Sep 2018 17:54:54 +0000
Message-ID: <47236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47236
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A package for doing ALSA stuff over Bluetooth with Bluez-5.

###### Things done

- [X] It works, assuming you can configure your ALSA.

NixOS-side support that will properly configure your ALSA for you is in the queue for a later PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47236
base-commit: 8346ddd9b63cb4c5a864f8dd272ba4a8dd24ed7a
