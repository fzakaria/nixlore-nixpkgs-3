From: "github-kjsj" <github-kjsj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Mon, 29 Jun 2020 02:01:07 +0000
Message-ID: <74281.c650862310@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-650862310
X-GitHub-Login: github-kjsj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add a second (albeit neophyte when it comes to NixOS) voice: I've run into this while using LVMRAID on LUKS, which this makes nonviable if we want to be able to survive a missing or dead device on boot.
