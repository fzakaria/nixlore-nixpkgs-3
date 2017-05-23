From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual does not list types.attrs as possible option type
Date: Tue, 23 May 2017 01:27:14 +0000
Message-ID: <25935.c303264194@nixpkgs.nixlore.dev>
In-Reply-To: <25935@nixpkgs.nixlore.dev>
References: <25935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25935#issuecomment-303264194
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm These two types don't seem to address the case though when you don't have any information to typecheck on, for example for an option that allows an arbitrary set of unknown contents that the user may specify (e.g for the purpose of turning it into JSON).

Neither submodules nor `attrsOf` seem to address that use case.

Also, it seems to me that in any case a documented option that suggests better alternatives (as you did here) is better than an undocumented option that doesn't suggest anything.
