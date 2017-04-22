From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Sat, 22 Apr 2017 11:49:29 +0000
Message-ID: <25068.c296367967@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-296367967
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with slim and i3. The only thing that fixes it for me is the `.xsession` hack (or rollback..)
