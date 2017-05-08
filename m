From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/hardware/all-firmware: add enableAllUnfreeFirmware
Date: Mon, 08 May 2017 18:45:16 +0000
Message-ID: <25567.c299955310@nixpkgs.nixlore.dev>
In-Reply-To: <25567@nixpkgs.nixlore.dev>
References: <25567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25567#issuecomment-299955310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But then the other option naming is also misleading `enableAllFirmware` does not enable all firmware. Also I do not understand why it is impure? IMHO adding to much options in this area to get hardware working, makes it hard for newcomers, which was the reason I did not want to add a second option here.
