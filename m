From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cjdns declarative configuration
Date: Thu, 28 Aug 2014 05:50:31 +0000
Message-ID: <3241.c53676316@nixpkgs.nixlore.dev>
In-Reply-To: <3241@nixpkgs.nixlore.dev>
References: <3241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3241#issuecomment-53676316
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:
I have reviewed the logic, nothing shady in makekey.c, the keys get regenerated only if those are missing from the filesystem.
This should be merged if it works on latest nixos (didn't test it).
