From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions on how to set a user shell correctly
Date: Mon, 12 Oct 2015 14:12:17 +0000
Message-ID: <9872.c147409787@nixpkgs.nixlore.dev>
In-Reply-To: <9872@nixpkgs.nixlore.dev>
References: <9872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9872#issuecomment-147409787
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default shell for NixOS users is `/run/current-system/sw/bin/bash`, which is exactly what it should be, IMHO. If some overwrites that default value with something else, then they'll get a different shell. I'm not sure how that situation ought to be improved?

@Profpatsch, would you mind making a concrete suggestion which part of the documentation should be changed and _how_ it should be changed in your opinion? A PR would be best, really.
