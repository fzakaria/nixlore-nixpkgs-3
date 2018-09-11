From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No obvious way to view manual in NixOS 18.09 VirtualBox image
Date: Tue, 11 Sep 2018 18:50:29 +0000
Message-ID: <46537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46537
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running the virtualbox image for NixOS 18.09, hit this usability issue.

### Steps to reproduce

1. Download the .ova file from
https://releases.nixos.org/nixos/18.09/nixos-18.09beta78.6f3bd5db2f4/nixos-18.09beta78.6f3bd5db2f4-x86_64-linux.ova
2. Start it up in VirtualBox.
3. Once logged in, click on the KDE menu.
4. Click "Applications" -> "System" -> "View NixOS documentation in a web browser".

KDE asks what to use to open the .html file. No real option is available, you will have to install it yourself.

### Possible solution

It would make sense to include a simple browser for graphical users. Alternatively, package documentation as a PDF and include a PDF reader.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46537
