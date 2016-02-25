From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Thu, 25 Feb 2016 03:01:49 +0000
Message-ID: <13134.c188579131@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-188579131
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long term, @iyzsong, I think any Nix user could reasonably expect that, when they install something, it should work. That's not the case with this package right now. I imagine that other packages could be affected by this, as well.

So I think that documentation is great in the meantime, but we should also think of a better solution.

I haven't had time to switch my system config around in the past couple of days, but when I do, I'll try and provide some details about what this look like when I install shared-mime-info via system package rather than build env. Maybe that will help show why the current postBuild isn't working.
