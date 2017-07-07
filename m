From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [printing] Add PPD driver for Dell-MFP-Laser-3115cn
Date: Fri, 07 Jul 2017 11:21:57 +0000
Message-ID: <27204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27204
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Please turn the attached PPD driver for the Dell-MFP-Laser-3115cn [1] into something which can be pointed to in a CUPS configuration. Unmodified redistribution is permitted by the copyright holder.

I had to rename the file to .txt instead of the original .ppd, because GitHub doesn't allow one to upload ppd files.

[Dell-MFP-Laser-3115cn.txt](https://github.com/NixOS/nixpkgs/files/1130809/Dell-MFP-Laser-3115cn.txt)

`nixpkgs/pkgs/misc/drivers/dell-3115cn` would be a good place to put it. 

[1] http://www.dell.com/support/home/us/en/04/product-support/product/dell-3115cn/drivers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27204
