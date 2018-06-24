From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: init at 6
Date: Sun, 24 Jun 2018 14:47:22 +0000
Message-ID: <42458.c399761979@nixpkgs.nixlore.dev>
In-Reply-To: <42458@nixpkgs.nixlore.dev>
References: <42458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42458#issuecomment-399761979
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean to put it into $out/bin for the runtime, so that the install script can be run by the user who needs to install it. I see you put the install instructions into `longDescription`, but do these really set up everything you need? https://github.com/oh-my-fish/oh-my-fish/blob/master/bin/install seems to do a lot not mentioned in your instructions. So imo it would be best to package that install script properly to handle that. (I won't comment on the code for now, which would need some adjustments as well).
