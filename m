From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Tue, 10 Mar 2015 12:39:30 +0000
Message-ID: <3594.c78045054@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-78045054
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forget about the above comment, I'm able to `nix-instantiate nixos/release-combined.nix -A tested` of commit ed75d61 (6 hours ago). It took about 2 minutes and 6.5gb of ram.
Also a commit of like 10 weeks ago requires about the same amount of time and ram, maybe slightly less time.

Perhaps I should try evaluating the whole release-combined instead of only "tested", not sure I will be able to do it with my ram :(
