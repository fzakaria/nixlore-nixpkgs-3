From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: missing parentheses
Date: Wed, 21 Dec 2016 16:58:22 +0000
Message-ID: <21324.c268575456@nixpkgs.nixlore.dev>
In-Reply-To: <21324@nixpkgs.nixlore.dev>
References: <21324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21324#issuecomment-268575456
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sheesh sorry about that. I do wish `or` syntax wasn't so picky though.

@edolstra what would you think of e.g. `??` or some other non-alphanumeric infix-looking thing as a replacement for `or` to avoid conflicts with valid identifiers?
