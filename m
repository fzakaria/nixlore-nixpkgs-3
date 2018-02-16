From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Fri, 16 Feb 2018 10:02:31 +0000
Message-ID: <22357.c366192650@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-366192650
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to be very(!) careful with pinning stuff to 1.0.2!! If something is linked to both versions it may fail at runtime, if possible nearly everything should be 1.1. That is one reason why I'm so reluctant in rushing this. This should probably not go into 18.03
