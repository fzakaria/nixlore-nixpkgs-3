From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] jackett: 0.10.365 -> 0.10.434
Date: Tue, 13 Nov 2018 17:36:04 +0000
Message-ID: <50309.c438364909@nixpkgs.nixlore.dev>
In-Reply-To: <50309@nixpkgs.nixlore.dev>
References: <50309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50309#issuecomment-438364909
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For applications that do depend on external services like this one, backporting seems like a good idea because it will also break if we not update it.
