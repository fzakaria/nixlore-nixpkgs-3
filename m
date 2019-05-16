From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nmap broken on new Darwin stdenv
Date: Thu, 16 May 2019 14:42:42 +0000
Message-ID: <61595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61595
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nmap` broke with the new Darwin stdenv changes. See log file here:

https://gist.github.com/dhess/6036918826b8fc97ac38947b082a75e3

This is a bit odd because Homebrew doesn't appear to be doing anything special to compile it:

https://github.com/Homebrew/homebrew-core/blob/master/Formula/nmap.rb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61595
