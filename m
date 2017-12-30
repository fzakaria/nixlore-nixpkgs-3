From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: determine whether libGL.so.1 is present
Date: Sat, 30 Dec 2017 15:32:18 +0000
Message-ID: <19518.c354552033@nixpkgs.nixlore.dev>
In-Reply-To: <19518@nixpkgs.nixlore.dev>
References: <19518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19518#issuecomment-354552033
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Is using glxinfo a good strategy? We don't know if it's installed (wasn't on my system) - what should happen if it isn't?
