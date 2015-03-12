From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Thu, 12 Mar 2015 12:00:43 +0000
Message-ID: <6584.c78467150@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-78467150
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer something like `meta.broken`, as we do have a hacky solution that works in some cases (ignoreCollisions = true) and have an idea for what a real solution would look like, but in the end it's not a big deal I suppose.
