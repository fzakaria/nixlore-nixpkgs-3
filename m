From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Liblapack atlas dependency optional
Date: Thu, 28 May 2015 19:41:00 +0000
Message-ID: <8042.c106575794@nixpkgs.nixlore.dev>
In-Reply-To: <8042@nixpkgs.nixlore.dev>
References: <8042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8042#issuecomment-106575794
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of having the ability to build liblapack without atlas, but I don't like the one expression that mixes build instructions for two versions. This is really uncommon in Nixpkgs; virtually no other expressions works this way. It's hard to read, IMHO, and it's hard to maintain because every change almost always affects two versions at the same time.
