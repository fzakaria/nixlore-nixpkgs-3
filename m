From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Fri, 28 Jul 2017 18:34:29 +0000
Message-ID: <25980.c318730464@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-318730464
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm @cstrahan I'd like to make progress on this, but at this point I'm at a loss about how to proceed.

It seems like, on the face of it, there's two potential approaches to adding the features that I need: extend the interface and function of the existing bundlerEnv (which is what #23000 did), or modularize into more, smaller components. My understanding over the last few months is that @cstrahan favors the former and @zimbatm the latter. 

Is there a way we can resolve this and get this merged?
