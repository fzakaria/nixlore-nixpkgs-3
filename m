From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When closing the lid, the laptop does not suspend
Date: Tue, 07 Oct 2014 18:48:17 +0000
Message-ID: <4416.c58238405@nixpkgs.nixlore.dev>
In-Reply-To: <4416@nixpkgs.nixlore.dev>
References: <4416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4416#issuecomment-58238405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would commit this at once with the default gnome3 switch to 3.12. It seems an overkill to check the chosen version of gnome and set the default value of `desktopManagerHandlesLidAndPower` based on this...
