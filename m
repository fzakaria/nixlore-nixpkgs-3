From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Tue, 29 May 2018 18:30:43 +0000
Message-ID: <40920.c392887191@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-392887191
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an option for the wrapper so it can be overridden sounds fine to me. Maybe we should keep it disabled by default since using PATH is now the default upstream, unless everybody thinks the wrapper makes more sense.
