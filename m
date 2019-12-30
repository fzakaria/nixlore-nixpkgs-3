From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver.{desktopManager,windowManager}.default configuration breaks after upgrade to master
Date: Mon, 30 Dec 2019 06:46:47 +0000
Message-ID: <76684.c569597603@nixpkgs.nixlore.dev>
In-Reply-To: <76684@nixpkgs.nixlore.dev>
References: <76684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76684#issuecomment-569597603
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, looks like there's a bug when constructing the legacy the session name from the legacy defaults. Specifically when only supplying a default for the window manager. Will fix.
