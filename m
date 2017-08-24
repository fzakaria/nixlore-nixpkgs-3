From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: default of IsolateClientAddr in SocksPort was inverted
Date: Thu, 24 Aug 2017 13:19:46 +0000
Message-ID: <28522.c324632479@nixpkgs.nixlore.dev>
In-Reply-To: <28522@nixpkgs.nixlore.dev>
References: <28522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28522#issuecomment-324632479
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I'm not disagreeing with you nor saying we should merge this PR, quite the opposite.  The PR only makes sense if disabling client isolation was the intended behavior to begin with, and then it's arguable that removing the fast option would be better, for the reasons you've already touched on. That's all :)
