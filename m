From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox isn't picking up mime type associations
Date: Thu, 09 Aug 2018 22:41:09 +0000
Message-ID: <44849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44849
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This works:
```
> xdg-mime query filetype foo.pdf
application/pdf
> xdg-mime query default application/pdf
okularApplication_pdf.desktop
```
but attempting to open a downloaded PDF from firefox just gives me an application choice dialog. The firefox wrapper seems to have `XDG_DATA_DIRS` set correctly, so I don't know what's wrong here.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44849
