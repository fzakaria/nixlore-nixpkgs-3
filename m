From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paxmarks aren't applied
Date: Wed, 25 May 2016 16:54:34 +0000
Message-ID: <15492.c221638071@nixpkgs.nixlore.dev>
In-Reply-To: <15492@nixpkgs.nixlore.dev>
References: <15492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15492#issuecomment-221638071
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat oh, so the stub actually overwrites the real function? IIRC, there have been no relevant changes after the paxmark mechanism was moved to the paxctl setup hook, so I think this may have been broken ever since.
