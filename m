From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre breaks kde 5 on unstable
Date: Thu, 16 Jun 2016 20:18:02 +0000
Message-ID: <16278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16278
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing calibre breaks kde 5, after installing the program I wasn't able to login with sddm and kde 5.
### Steps to reproduce

Add calibre to the config file, rebuild, try to login with kde 5.
## Technical details

Using NixOS, 16.09.git.66964a5.

Kde was built against 5.6.1 and calibre pulls in qt55, will that be the reason ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16278
