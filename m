From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcrypt for hashedPassword(?)
Date: Fri, 10 Jun 2016 07:00:59 +0000
Message-ID: <11201.c225108198@nixpkgs.nixlore.dev>
In-Reply-To: <11201@nixpkgs.nixlore.dev>
References: <11201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11201#issuecomment-225108198
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone link a proper source that explains how glibc's SHA-512 based `crypt()` method is broken? I see no evidence of that linked anywhere here. Seems to me like enforcing good passphrase policies will do more for real security than changing the hashing method (unless it is trivially broken, of course).
