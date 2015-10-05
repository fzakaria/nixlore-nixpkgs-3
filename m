From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: fails to start with xauth error
Date: Mon, 05 Oct 2015 11:07:31 +0000
Message-ID: <10211.c145496881@nixpkgs.nixlore.dev>
In-Reply-To: <10211@nixpkgs.nixlore.dev>
References: <10211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10211#issuecomment-145496881
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My leading theory is that sddm is ignoring /etc/sddm.conf.

Yes, that seems to be the problem. I'll see if I can figure out why...
