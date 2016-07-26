From: "justinweiss" <justinweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 26 Jul 2016 16:07:03 +0000
Message-ID: <8849.c235317791@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-235317791
X-GitHub-Login: justinweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most people will build both 32-bit and 64-bit wine, because 64-bit builds will only run 64-bit software. There's a WoW64 thing that allows both kinds of software to be run, but still requires both 32- and 64-bit builds: https://wiki.winehq.org/Building_Wine#Shared_WoW64
