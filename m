From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysaml depends on pythonFull?
Date: Tue, 04 Oct 2016 15:43:59 +0000
Message-ID: <19225.c251427382@nixpkgs.nixlore.dev>
In-Reply-To: <19225@nixpkgs.nixlore.dev>
References: <19225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19225#issuecomment-251427382
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we don't build `dbm` extension when whitelisting for minimal python.
