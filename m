From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update macOS frameworks from 10.9 to 10.10
Date: Wed, 15 Mar 2017 02:45:45 +0000
Message-ID: <23907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23907
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my second attempt to get Hypervisor.framework and friends into nixpkgs, as well as bumping all the framework headers. I haven't had time to figure out how to solve the issues with the 10.11 frameworks, but for now this seemed to work. Someday we'll get 10.11 and a more reliable CF but today is not that day 😄 

cc @LnL7 @acowley, especially if you can easily test a bunch of framework-using packages! I've tested `vim`, `mysql`, `emacs25Macport`, and `xhyve`, and they all seem to work with these changes.

Edit: err, `emacs25Macport` didn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23907
base-commit: f5ccf24028982048f7ca55581435944494653a4a
