From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: break into own package
Date: Sun, 25 Sep 2016 06:40:14 +0000
Message-ID: <18935.c249405808@nixpkgs.nixlore.dev>
In-Reply-To: <18935@nixpkgs.nixlore.dev>
References: <18935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18935#issuecomment-249405808
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember there used to be a strong consensus for keeping the pythonPackages set intact but creating top level aliases, @domenkozar @FRidh might chime in. Either way, these kind of changes looses blame information which is why I don't like them. I think it would be better to add an all-packages aliases instead like we do for so many other packages in the similar situation.
