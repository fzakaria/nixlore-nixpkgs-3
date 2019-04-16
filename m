From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update libimobiledevice packages, fix usbmuxd
Date: Tue, 16 Apr 2019 22:10:49 +0000
Message-ID: <59734.r227470486@nixpkgs.nixlore.dev>
In-Reply-To: <59734@nixpkgs.nixlore.dev>
References: <59734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59734#pullrequestreview-227470486
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Things tested with IOS 12.2

* `usbmuxd` works
  No problems when I inspect the output in the journal
* `ifuse` works
* listed applications with `ideviceinstaller -l`

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
