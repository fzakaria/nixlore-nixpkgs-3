From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove PKG_CONFIG_PATH from profileRelativeEnvVars
Date: Wed, 19 Aug 2015 11:47:50 +0000
Message-ID: <9339.c132559552@nixpkgs.nixlore.dev>
In-Reply-To: <9339@nixpkgs.nixlore.dev>
References: <9339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9339#issuecomment-132559552
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I'm not familiar with LIBRARY_PATH and C_INCLUDE_PATH. AFAIK, pkg-config returns all flags that are needed.

I can of course add PKG_CONFIG_PATH in my configuration.nix.

Btw, should we remove PERL5LIB also then?
