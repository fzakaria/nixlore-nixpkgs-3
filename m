From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils 2.33.1
Date: Tue, 21 Jan 2020 18:46:57 +0000
Message-ID: <78197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78197
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`binutils` is currently `2.31.1` in nixpkgs master. It was released in July 2018.

`2.33.1` was released in October 2019. It contains a few improvements and may also contains fix for some vulnerabilities: https://github.com/NixOS/nixpkgs/issues/63061

Is there a reason to keep the old version in nixpkgs, other than a lack of manpower?

I'd be happy to do this work, but I just want to be sure that I was not starting a long, difficult and redundant work. I already tried a "naive" bump of the `version` and `sha256` but it does not work, mostly because most of the patchs are not valid anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78197
