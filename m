From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: integrate a new CoreFoundation
Date: Sat, 15 Sep 2018 20:44:17 +0000
Message-ID: <46704.c421631773@nixpkgs.nixlore.dev>
In-Reply-To: <46704@nixpkgs.nixlore.dev>
References: <46704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46704#issuecomment-421631773
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged it but will be around for another week and will happily back it out if someone critical breaks as a result. I think `qt4` will break for a bit due to its use of a long-deprecated API in CF, but I opened https://github.com/NixOS/nixpkgs/issues/46719 in response to that. I'd rather just kill qt4 honestly.

I still welcome feedback on this PR!
