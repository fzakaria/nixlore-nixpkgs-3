From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow users to specify their own SSH moduli file
Date: Tue, 20 Jan 2015 14:57:39 +0000
Message-ID: <5870.c70665854@nixpkgs.nixlore.dev>
In-Reply-To: <5870@nixpkgs.nixlore.dev>
References: <5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5870#issuecomment-70665854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Devs, I intentionally specified there `-gt 10` in order to make sure that there are at least 10 stronger than 2048 bits length primes, otherwise it will use default openssh provided moduli.
