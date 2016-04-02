From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable the Yama LSM
Date: Sat, 02 Apr 2016 22:58:46 +0000
Message-ID: <14392.c204817942@nixpkgs.nixlore.dev>
In-Reply-To: <14392@nixpkgs.nixlore.dev>
References: <14392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14392#issuecomment-204817942
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the point where a ptrace attack becomes viable, it seems to me you're already more or less pwned, or soon going to be. The way I see it, this proposal breaks a legitimate use-case out of the box for what I consider dubious gain, but I can see where you're coming from and it's easy enough to weaken the restriction, so I don't think it' worth debating the merits of this any further.
