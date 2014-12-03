From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Wed, 03 Dec 2014 20:01:52 +0000
Message-ID: <5200.c65478838@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65478838
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.xprofile should not source .profile. That should be left to the user. In short, .xprofile and .profile should be unrelated.  I also think these discussions should not be done here. I suggest we close this issue, because it's really just the ignorance of the issue starter which is the problem here.
