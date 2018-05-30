From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [meta] The perfect ruby development platforms
Date: Wed, 30 May 2018 19:32:48 +0000
Message-ID: <13945.c393289008@nixpkgs.nixlore.dev>
In-Reply-To: <13945@nixpkgs.nixlore.dev>
References: <13945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13945#issuecomment-393289008
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I think there remains *some* incidental complexity in the `bundlerEnv` and `bundlerApp` expressions, but there are some assumptions made by the Ruby ecosystem that are being compensated for. I'd be interested in reviewing those to try to simplify, but I wouldn't expect more than a 10-20% improvement.
