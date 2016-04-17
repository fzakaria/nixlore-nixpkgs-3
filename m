From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt4: add a toplevel entry for the version skype uses
Date: Sun, 17 Apr 2016 13:40:03 +0000
Message-ID: <14751.c211017316@nixpkgs.nixlore.dev>
In-Reply-To: <14751@nixpkgs.nixlore.dev>
References: <14751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14751#issuecomment-211017316
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect a large portion of the nixpkgs users have Skype installed, so saving hydra from building it once, is resulting in many more local builds which isn't efficient.

Do we agree that hydra should build what skype needs?
And if so, what is the appropriate code change? (The one I'm suggesting will only build the i686 version which is something vs building all platforms…)
