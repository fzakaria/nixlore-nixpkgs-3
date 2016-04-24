From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS manual should always use correct NixOS version
Date: Sun, 24 Apr 2016 14:00:49 +0000
Message-ID: <14946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14946
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from the manual (https://nixos.org/releases/nixos/16.03/nixos-16.03.616.4ac4b35/manual/index.html):

```
It’s often inconvenient to develop directly on the master branch, since if somebody has just committed (say) a change to GCC, then the binary cache may not have caught up yet and you’ll have to rebuild everything from source. So you may want to create a local branch based on your current NixOS version:

$ nixos-version
14.04.273.ea1952b (Baboon)
```

As a user I would expect to see outputs which I will actually see on my system (which is what the text suggests). While it is perfectly obvious how to interpret this, I would like to see manuals which are correct. So, in this case I would refer to some 16.X version. 

A solution is to automatically insert the right versions in some documentation build process.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14946
