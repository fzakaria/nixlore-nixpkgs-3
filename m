From: "Thinkofname" <Thinkofname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitlab secrets backwards
Date: Thu, 12 Sep 2019 20:15:19 +0000
Message-ID: <68613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68613
X-GitHub-Login: Thinkofname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I was trying to setup a gitlab instance using the 19.09 staging changes and started to get crypto errors. 

I noticed that when setting up the secrets the db and otp values are switched https://github.com/NixOS/nixpkgs/blob/9ec45cc56ecada2a4b181ee5073b839f2fc019aa/nixos/modules/services/misc/gitlab.nix#L809-L810

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68613
