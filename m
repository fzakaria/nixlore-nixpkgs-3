From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaJIT: cannot override version & packages
Date: Wed, 01 May 2019 22:55:09 +0000
Message-ID: <60469.c488473649@nixpkgs.nixlore.dev>
In-Reply-To: <60469@nixpkgs.nixlore.dev>
References: <60469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60469#issuecomment-488473649
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems likely to be the same underlying issue I fixed with #60340 -- which I think is after the commit your channel is using (err, not sure if it's reached a channel yet, FWIW).
