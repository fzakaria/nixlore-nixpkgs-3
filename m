From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh server secure configuration
Date: Fri, 22 May 2015 11:47:11 +0000
Message-ID: <5809.c104640652@nixpkgs.nixlore.dev>
In-Reply-To: <5809@nixpkgs.nixlore.dev>
References: <5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5809#issuecomment-104640652
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, switching the generated default keys to RSA4096 and ED25519 sounds reasonable to me. I suppose we're not creating any glaring incompatibilities with older clients by choosing those algorithms.
