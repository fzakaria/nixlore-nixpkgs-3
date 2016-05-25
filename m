From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paxmarks aren't applied
Date: Wed, 25 May 2016 13:51:38 +0000
Message-ID: <15492.c221582449@nixpkgs.nixlore.dev>
In-Reply-To: <15492@nixpkgs.nixlore.dev>
References: <15492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15492#issuecomment-221582449
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My experiments indicate that bash normally overwrites existing function definitions, I don't understand why that doesn't happen here. It looks like it _should_ work but doesn't ...
