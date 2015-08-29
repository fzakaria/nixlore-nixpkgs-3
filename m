From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: embed path to mesa (libGL) in Qt mkspecs file
Date: Sat, 29 Aug 2015 14:40:39 +0000
Message-ID: <9524.c135993961@nixpkgs.nixlore.dev>
In-Reply-To: <9524@nixpkgs.nixlore.dev>
References: <9524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9524#issuecomment-135993961
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I could use sed, but I think using patch is better, because then we'd know when it breaks (sed silently fail). Besides, patch allows many lines of "fuzz" if I'm not mistaken, so I don't think it will be that difficult to maintain.

I'm sure there are more things we could/should set paths to in mkspecs. But this is the only thing I've been bitten by so far, and I'm trying to make small, incremental changes.
