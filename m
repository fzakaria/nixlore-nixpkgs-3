From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: guard against an easy mistake
Date: Sun, 12 Aug 2018 11:40:14 +0000
Message-ID: <44928.c412336991@nixpkgs.nixlore.dev>
In-Reply-To: <44928@nixpkgs.nixlore.dev>
References: <44928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44928#issuecomment-412336991
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't really, but writing these ifs everywhere would seem cumbersome, if you want to pass the negative flags as well.
