From: "NWuensche" <NWuensche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Where is the Cups Log FIle?
Date: Mon, 21 Aug 2017 14:12:57 +0000
Message-ID: <28440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28440
X-GitHub-Login: NWuensche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm trying to set up my Printer and need therefore the log from cups. However, I added `services.printing.extraConf = ''LogLevel debug'';` to my configuration.nix, rebuilt, but I can't find this log file. Could someone please explain where one can find it? 

Thanks in advance,
Niklas

https://github.com/NixOS/nixpkgs/blob/f4c3bdc1dfdc2418b7b9f908cb254e9fdd883b44/nixos/modules/services/printing/cupsd.nix#L69

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28440
