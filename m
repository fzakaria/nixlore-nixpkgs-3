From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quaternion seems to miss some (runtime) qt dependencies
Date: Sun, 01 Apr 2018 03:39:45 +0000
Message-ID: <37697.c377741406@nixpkgs.nixlore.dev>
In-Reply-To: <37697@nixpkgs.nixlore.dev>
References: <37697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37697#issuecomment-377741406
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

telegram-desktop is presumably a Qt application and with that in the user environment you ended up with conflicting Qt versions. I suggest you get rid of *all* Qt applications from the user environment and install them globally to avoid any unpleasant surprises.
