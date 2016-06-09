From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: mktexpk: Cannot find mktex.opt; check your installation
Date: Thu, 09 Jun 2016 11:14:00 +0000
Message-ID: <16088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16088
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When compiling my document with texlive, I get:

```
kpathsea: Running mktexpk --mfmode / --bdpi 600 --mag 0+480/600 --dpi 480 ark10
mktexpk: Cannot find mktex.opt; check your installation.
kpathsea: Appending font creation commands to missfont.log.
```

missingfont.log:

```
mktexpk --mfmode / --bdpi 600 --mag 0+480/600 --dpi 480 ark10
```

I don't know what this means. I had this problem already, but I don't know how to solve it.
### Steps to reproduce

Unfortunately, this happens with my bachelors thesis, which lives in a private repository and I don't think I'm allowed to open the repo by now.
## Technical details
- System: 16.09pre84107.be5b596 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84674.fbde3a7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16088
