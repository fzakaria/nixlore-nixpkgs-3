From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Mon, 02 Mar 2015 12:25:32 +0000
Message-ID: <6584.c76703269@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-76703269
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, hm, the env thing is a bit different actually. Probably we need some way to exclude core packages from the built env, or if not exclude let other things take priority. I don't really know the details about how envs are built, @peti do you know how this might be done easily? If not I'll take a look, please let me know.
