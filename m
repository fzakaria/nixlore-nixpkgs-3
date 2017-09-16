From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ixgbevf: Suspected impurity
Date: Sat, 16 Sep 2017 01:32:42 +0000
Message-ID: <29448.c329936319@nixpkgs.nixlore.dev>
In-Reply-To: <29448@nixpkgs.nixlore.dev>
References: <29448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29448#issuecomment-329936319
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around it on Ubuntu with `sudo mv /boot2 /boot` -- just very important to undo that once the build is done, otherwise the system won't boot any more.

I suspect that hydra's sandboxing hides this issue.
