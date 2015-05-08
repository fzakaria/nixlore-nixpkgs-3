From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5: add printer
Date: Fri, 08 May 2015 11:46:53 +0000
Message-ID: <7588.c100206759@nixpkgs.nixlore.dev>
In-Reply-To: <7588@nixpkgs.nixlore.dev>
References: <7588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7588#issuecomment-100206759
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah it is kde 4, but I intended to install version 5.

```
[joelmo@jmdesk:~]$ nix-env -iA nixos.pkgs.kde5.print-manager
replacing old ‘print-manager-14.12.3’ installing ‘print-manager-14.12.3’ ... 
[joelmo@jmdesk:~]$ kde-add-printer -v Qt: 4.8.6 KDE Development Platform: 4.14.6 AddPrinter: 0.3.0
```
