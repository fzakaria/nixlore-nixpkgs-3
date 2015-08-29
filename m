From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tribler fails to start
Date: Sat, 29 Aug 2015 17:44:57 +0000
Message-ID: <9457.c136018275@nixpkgs.nixlore.dev>
In-Reply-To: <9457@nixpkgs.nixlore.dev>
References: <9457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9457#issuecomment-136018275
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cheecheeo/nixpkgs/tree/m2cryptoswig1 is a proof-of-concept downgrade patch and works for me. Once https://github.com/martinpaljak/M2Crypto/issues/60 is resolved an upgrade patch would seem like a better approach.
