From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Documentation: reword "Obtaining NixOS" paragraph to remove contradiction + update link
Date: Thu, 04 Jan 2018 00:47:17 +0000
Message-ID: <33406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33406
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Questions asked on `#nixos` channel.

 * https://botbot.me/freenode/nixos/2018-01-04/?msg=95328174&page=1

The paragraph was saying that Unetbootin was the preferred method of creating the USB drive. I'm pretty sure that the preferred method is the one documented in *2.1. Booting from a USB Drive*.

Furthermore, the wiki link has been changed (in a separate commit) to the new section that describes making the installation media. I think this still relevant since it describes a way to create the USB drive from Windows, which I tested personally recently.

###### Things done

The manual was built locally and links are working as expected.

* * *

I am asking that the changes are cherry-picked in a way that updates the official documentation on the website. I'm not sure whether it's my job to do so (cherry picking the changes) or if it's a maintainer's job.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33406
base-commit: e7524ad3a311c0f8ca57614b0a92bb42bcea9559
