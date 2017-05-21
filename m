From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual does not list types.attrs as possible option type
Date: Sun, 21 May 2017 11:30:27 +0000
Message-ID: <25935.c302930954@nixpkgs.nixlore.dev>
In-Reply-To: <25935@nixpkgs.nixlore.dev>
References: <25935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25935#issuecomment-302930954
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be a simple oversight, but it's possibly best left unmentioned to encourage use of `attrsOf`  or submodules instead, which I believe offer better docs and type checking compared to `attrs`.
