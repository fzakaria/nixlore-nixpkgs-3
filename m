From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: i3lock/xlockmore can no longer verify my password through PAM
Date: Thu, 16 Feb 2017 12:18:23 +0000
Message-ID: <22862.c280315889@nixpkgs.nixlore.dev>
In-Reply-To: <22862@nixpkgs.nixlore.dev>
References: <22862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22862#issuecomment-280315889
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to add just another data point: `xlockmore` has the same problem.

Curiously enough, when I run either screen locker with "sudo" and enter `root`'s password, both of them unlock just fine! So the problem appears to be related to PAM denying the authentication for normal users.
