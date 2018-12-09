From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/i3wm: fix terminal title (test is broken on master)
Date: Sun, 09 Dec 2018 17:45:10 +0000
Message-ID: <51792.c445556949@nixpkgs.nixlore.dev>
In-Reply-To: <51792@nixpkgs.nixlore.dev>
References: <51792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51792#issuecomment-445556949
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can update the gnome3 test if it's wanted. I'm guessing it works due to gnome-terminal starting up with  `Terminal` as a title and takes long enough to change for the `waitForWindow` to pick it up.
