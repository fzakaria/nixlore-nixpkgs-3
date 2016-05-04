From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Wed, 04 May 2016 11:51:21 +0000
Message-ID: <12847.c216837966@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-216837966
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty small relative to the rest of evolution.

I thought about this, but I think it would have to be built with _both_ evolution-data-server _and_ evolution, meaning (as I understand it) that those two large builds would have to be unified. At least, the expression I have for evolution-ews currently depends on both.
