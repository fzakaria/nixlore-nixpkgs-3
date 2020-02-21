From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim (luajitPackages.luv) does not install correctly
Date: Fri, 21 Feb 2020 10:55:38 +0000
Message-ID: <80704.c589604283@nixpkgs.nixlore.dev>
In-Reply-To: <80704@nixpkgs.nixlore.dev>
References: <80704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80704#issuecomment-589604283
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I agree with that conclusion.  For me, on e2b4abe3c8f the build is broken with the error above and on current master it isn't.  EDIT: note that the channels lag behind, usually less than a couple days, but sometimes we get a week or two due to some harder regression.
