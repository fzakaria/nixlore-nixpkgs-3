From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add EventStore package
Date: Sat, 09 May 2015 17:50:43 +0000
Message-ID: <7752.c100523017@nixpkgs.nixlore.dev>
In-Reply-To: <7752@nixpkgs.nixlore.dev>
References: <7752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7752#issuecomment-100523017
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga squashed and rebased onto master.

I now had to include a patch since master just got upgraded to Mono 4 and EventStore incorrectly would detect it as Mono 2 and refuse to start.

I've tested that v8 doesn't even rebuild; and that both v8_3_24_10 and eventstore seem to work.
