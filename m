From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Sun, 17 Apr 2016 20:49:27 +0000
Message-ID: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is _not_ what I expect to see after a successful upgrade (i.e. one that has an exit status of zero). 

![brokennixos](https://cloud.githubusercontent.com/assets/16732294/14589901/b15a6000-04ed-11e6-995f-3d0984f0ff22.png)

How can this situation be salvaged? None of the grub entries work. I do use ZFS, but that's it complexity wise. I would like to receive some assistance in getting this to work again. 

If I could have run some VM automatically to verify the setup next time, I would have preferred to do that, instead of having to write this bug report again. 

But with releases like this, I am not sure whether it is wise to call it an "upgrade". IMHO, this (16.03) should never have been released in the first place. 

Should I use some kind of rescue CD?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14789
