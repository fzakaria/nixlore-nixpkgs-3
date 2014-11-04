From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11
Date: Tue, 04 Nov 2014 16:33:29 +0000
Message-ID: <4831.c61668468@nixpkgs.nixlore.dev>
In-Reply-To: <4831@nixpkgs.nixlore.dev>
References: <4831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4831#issuecomment-61668468
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only see three commits in-between: adding dmenu2 can't break anything, and you probably don't use elixir in you session. That only leaves the kernel config change 0fa57137c, but that one doesn't seem dangerous either. To me it seems like some other factor causes the problem.
