From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doesn't work autologin with Gnome 3
Date: Wed, 09 May 2018 21:30:36 +0000
Message-ID: <40178.c387881652@nixpkgs.nixlore.dev>
In-Reply-To: <40178@nixpkgs.nixlore.dev>
References: <40178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40178#issuecomment-387881652
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce the problem in a vm checked out at 2352d46904d and on unstable (6e6005c2af7ea45f08f2bcdc07e87b2bc4379fd3).

On 2352d46904d the first attempt to launch gnome shell fails, but it then gets successfully relaunched. on unstable the VM simply hangs. Without a delay things works as expected on unstable. Does it work without a delay @nesnera?

No idea what the problem is really, though I guess it's just one more reason to rework the whole display-manager and session setup.
