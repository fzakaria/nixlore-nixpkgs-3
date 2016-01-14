From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Thu, 14 Jan 2016 12:14:48 +0000
Message-ID: <11556.c171629317@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-171629317
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe dolphin has a dependency that don't get loaded if it's executed in a standalone mode?

That must be it. The simplest possibility is that the icons are missing; does it work in Awesome if you put `kde5.breeze-icons` into `environment.systemPackages`?
