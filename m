From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow biding sshd to specified addresses.
Date: Mon, 01 Sep 2014 20:41:26 +0000
Message-ID: <3901.c54090540@nixpkgs.nixlore.dev>
In-Reply-To: <3901@nixpkgs.nixlore.dev>
References: <3901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3901#issuecomment-54090540
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vlstill just create a new branch, cherry pick it the way you want it to
be, then force push it over this branch with `git push origin
newbranch:ssh_ip`
