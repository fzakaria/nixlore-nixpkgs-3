From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When a local kernel build is needed, there needs to be a way to only build modules that are actually used.
Date: Wed, 24 Aug 2016 03:50:31 +0000
Message-ID: <17949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17949
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I have a little embedded PC which I run NixOS on, and it has a slightly altered kernel config. Whenever there's an update to any of the kernel dependencies, it means the kernel has to be rebuilt, which takes about two hours. Most of that time is spent on driver modules which will never be required. So, there needs to be a way to specify that it should only build drivers that are actually applicable!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17949
