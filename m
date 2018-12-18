From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau needs video decode firmwares from the nvidia driver
Date: Tue, 18 Dec 2018 18:40:07 +0000
Message-ID: <51944.c448325105@nixpkgs.nixlore.dev>
In-Reply-To: <51944@nixpkgs.nixlore.dev>
References: <51944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51944#issuecomment-448325105
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, I've known about that for a very long time, but I'm unlikely to ever find time for implementation.  Nouveau tends to have relatively lots of other problems as well (slow 3D, power management, ...) and by using the firmware you won't be fully on open-source anyway.
