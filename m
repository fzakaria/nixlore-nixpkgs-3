From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add custom certificates to firefox
Date: Wed, 01 Aug 2018 06:06:41 +0000
Message-ID: <44291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44291
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was recently given certificates to install in my browser (firefox). I managed to install the certificate manually but is there a way to automate that via nix ? My first idea was to look at the firefox wrapper but I am not sure what's the correct process to add a user certificate store to firefox, if there is any, if one should hack around or if installing it manually is just simpler.

I found that link  https://wiki.mozilla.org/CA:AddRootToFirefox

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44291
