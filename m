From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbols to cpp template instantiation
Date: Mon, 01 Jan 2018 23:08:28 +0000
Message-ID: <28896.c354683593@nixpkgs.nixlore.dev>
In-Reply-To: <28896@nixpkgs.nixlore.dev>
References: <28896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28896#issuecomment-354683593
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope it's something simple like that. In any event if you run our wrapped cc with `NIX_CC=1`, you can see what flags it has and troubleshoot accordingly.
