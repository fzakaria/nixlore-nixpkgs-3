From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Fri, 15 Jun 2018 23:55:24 +0000
Message-ID: <42075.c397769476@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397769476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that commit should at least make this somewhat usable.
As far as I can tell, most emulators work, I can't get WINE to work no matter what I do, same with this error on Citra: `This application failed to start because it could not find or load the Qt platform plugin "xcb"` - It's a QT issue or some sort. Mednafen is weird with sound, not the fault of this package.
