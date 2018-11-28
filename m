From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib is missing hardware floating support
Date: Wed, 28 Nov 2018 19:53:03 +0000
Message-ID: <51184.c442582178@nixpkgs.nixlore.dev>
In-Reply-To: <51184@nixpkgs.nixlore.dev>
References: <51184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51184#issuecomment-442582178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a gazillion things one would want to very for embedded besides hard/soft float. I'm sort of morally opposed to multi-lib with embedded especially (in addition to my general disdain for building libraries with compilers), because 1,2, even 10 sizes do *not* fit all.
