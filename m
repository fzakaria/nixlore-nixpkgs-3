From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder exec python processes which don't inherit the python path
Date: Thu, 24 Oct 2019 21:46:48 +0000
Message-ID: <70986.c546116695@nixpkgs.nixlore.dev>
In-Reply-To: <70986@nixpkgs.nixlore.dev>
References: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986#issuecomment-546116695
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right. Seems I must have been crossing my versions somewhere as the pyqt 5.13 restriction has already been addressed in master.

I've now fixed my changes to the point were they build a valid spyder. I've verified the `withPackages` override works in the sense the resulting package has the intended change in it.

Unfortunately I can't run it without (I expect) upgrading my system to something closer to master due what looks like some variant of this older #24256 issue.
