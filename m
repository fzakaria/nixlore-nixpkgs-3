From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox test is failing
Date: Sun, 11 Jan 2015 14:43:54 +0000
Message-ID: <5708.c69496742@nixpkgs.nixlore.dev>
In-Reply-To: <5708@nixpkgs.nixlore.dev>
References: <5708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5708#issuecomment-69496742
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a diff between the closure of my vbox and the hydra one, the runtime paths are all the same except for vbox. So the difference must be in the vbox contents itself.
Now I'd need the .drv of hydra to ensure that also build deps are the same. How would I get it?

Building vbox locally in the while so I can do a binary diff between the two.
