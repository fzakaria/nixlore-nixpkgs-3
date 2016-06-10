From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcrypt for hashedPassword(?)
Date: Fri, 10 Jun 2016 08:26:24 +0000
Message-ID: <11201.c225122398@nixpkgs.nixlore.dev>
In-Reply-To: <11201@nixpkgs.nixlore.dev>
References: <11201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11201#issuecomment-225122398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_This is probably no good place to discuss it._ I personally think it's mostly a nitpick. It will make no _significant_ difference in the arguably most common cases:
- "high-entropy" passwords, as in any case the attack cost is multiplied by 2^(entropy bits);
- dictionary passwords (unless you use just your phone to crack it).

And, having spent a couple years with computational complexity theory, I'd also rather go for memory-costly algorithms than CPU-costly ones.
