From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hostname to /etc/hosts
Date: Mon, 26 Jan 2015 11:22:10 +0000
Message-ID: <5986.c71446912@nixpkgs.nixlore.dev>
In-Reply-To: <5986@nixpkgs.nixlore.dev>
References: <5986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5986#issuecomment-71446912
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had the same problem with `emacs` (and fixed it the same way, by adding my hostname to `/etc/hosts`). This seems to be a special feature of `emacs`, though, other tools do not have that problem.
