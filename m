From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HAProxy and Lua integration not working quite right
Date: Mon, 25 Sep 2017 13:44:44 +0000
Message-ID: <29624.c331885490@nixpkgs.nixlore.dev>
In-Reply-To: <29624@nixpkgs.nixlore.dev>
References: <29624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29624#issuecomment-331885490
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no clue at all. :/

When it came to LUA I tried to get everything running as far as it seemed to be working. It obviously doesn't.

@purefn `haproxy -vv` states that it is built with LUA, right?

It's probably just some kind of environment variable, as you say. Could you give me a minimal failing example? I will look into it later then.
