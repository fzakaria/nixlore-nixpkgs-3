From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] broadcom-bt-firmware: init at 12.0.1.1011
Date: Tue, 16 May 2017 12:47:15 +0000
Message-ID: <25478.c301771146@nixpkgs.nixlore.dev>
In-Reply-To: <25478@nixpkgs.nixlore.dev>
References: <25478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25478#issuecomment-301771146
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, do I need to enable any settings for getting the broadcom firmware loaded?
I have added the following to my configuration.nix:
` hardware = {
     firmware = [pkgs.broadcom-bt-firmware];
     enableAllFirmware = true;
  };`
