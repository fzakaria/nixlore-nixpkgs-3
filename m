From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Mon, 07 Sep 2015 07:52:08 +0000
Message-ID: <9471.c138218929@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-138218929
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker I agree systemd is a critical component (the most critical?) in our ecosystem, but we've delayed the release for too many months already. If I have anything to say at this, we will skip systemd upgrade in this release and do it for the next one.

We have to be aware bumping systemd isn't a task that comes 2 weeks before the release, but rather somewhere in middle of development.
