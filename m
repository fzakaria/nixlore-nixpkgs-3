From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow untrusted certs for fixed-output derivations
Date: Sat, 18 May 2013 08:26:31 +0000
Message-ID: <540.c18097175@nixpkgs.nixlore.dev>
In-Reply-To: <540@nixpkgs.nixlore.dev>
References: <540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540#issuecomment-18097175
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend to this is explicitly, when you really want that behaviour. So something like passing a parameter that enables the insecure flag
