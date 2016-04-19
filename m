From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcre library is built without UTF8 support
Date: Tue, 19 Apr 2016 18:22:19 +0000
Message-ID: <14830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14830
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Pandoc shows this error:
pandoc: Text.Regex.PCRE.Light: Error in regex: this version of PCRE is compiled without UTF support
### Steps to reproduce

I tried to convert rmarkdown document to html using pandoc from Nix. This is a part of a standard process to build an R package. The R package I was trying to build is configured to use UTF-8 encoding. 
## Technical details
- System: Red Hat Enterprise Linux 6.6
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre81563.cfdef68"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14830
