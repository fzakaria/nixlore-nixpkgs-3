From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Duo Security module and uid/gid support for /etc files
Date: Sat, 22 Feb 2014 17:45:11 +0000
Message-ID: <1775.c35808895@nixpkgs.nixlore.dev>
In-Reply-To: <1775@nixpkgs.nixlore.dev>
References: <1775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1775#issuecomment-35808895
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge this quite yet. I have some improvements to the module interface (using `types.bool` instead of `str`) and I'm working on the PAM integration to see if it can be sensible.
