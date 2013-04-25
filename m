From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Add lightdm and lightdm-gtk-greeter
Date: Thu, 25 Apr 2013 17:16:33 +0000
Message-ID: <420.c17023553@nixpkgs.nixlore.dev>
In-Reply-To: <420@nixpkgs.nixlore.dev>
References: <420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420#issuecomment-17023553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, this is the DM of choice for me now, I used to have problems with slim and KDM is too heavy.

While debugging the x-updates branch I found that lightdm was trying to use ConsoleKit. It will probably be a very similar problem to https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17019125 (the single comment). There might be some solution already somwhere... I'm looking into the bug reports right now.
