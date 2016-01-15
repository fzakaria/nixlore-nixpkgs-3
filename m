From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox broken with new wrapper regime
Date: Fri, 15 Jan 2016 12:01:15 +0000
Message-ID: <12403.c171944093@nixpkgs.nixlore.dev>
In-Reply-To: <12403@nixpkgs.nixlore.dev>
References: <12403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12403#issuecomment-171944093
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat this goes away if I `git revert -m 1 98218971c210bd0e65b0171ea5d0680544c16701`, so it seems clearly to be something to do with your change.
