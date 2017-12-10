From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable webrender
Date: Sun, 10 Dec 2017 06:45:21 +0000
Message-ID: <32515.c350528831@nixpkgs.nixlore.dev>
In-Reply-To: <32515@nixpkgs.nixlore.dev>
References: <32515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32515#issuecomment-350528831
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't --enable-webrender=build be a better option?

Oh, I didn't know about that option.  I was just following the guide at https://wiki.mozilla.org/Platform/GFX/Quantum_Render, which doesn't mention it at all.  I have added the `=build` to the PR since it seems to be used by mozilla's builds as well.

> read: eventually break

To be fair, webrender seems to be pretty stable in my (limited) testing so far.
