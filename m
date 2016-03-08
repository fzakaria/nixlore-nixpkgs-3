From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest Splix version breaks printing on Samsung ML-2510
Date: Tue, 08 Mar 2016 12:28:06 +0000
Message-ID: <13734.c193765171@nixpkgs.nixlore.dev>
In-Reply-To: <13734@nixpkgs.nixlore.dev>
References: <13734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13734#issuecomment-193765171
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti could you try something for me: With the newer version **recreate** your printer, please?

I was just about to dig deeper and I noticed, that the file version changed indeed, from your version `SpliX V. 2.0.0` -> `2.0.0` in the newer version. In the update notes for splix, it says

```
Installation:
-------------

  +=======================================================================+
  |                  !!!      IMPORTANT NOTICE      !!!                   |
  +=======================================================================+
  |      If you are upgrading your current version, you MUST delete       |
  |     your printer in the CUPS interface and install it again. This     |
  |   operation MUST be done since CUPS make a copy of the PPD file and   |
  |                this file is modified between versions.                |
  +=======================================================================+
```
