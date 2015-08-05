From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv: 2.4.0 -> 2.5.0
Date: Wed, 05 Aug 2015 21:56:38 +0000
Message-ID: <9089.c128161575@nixpkgs.nixlore.dev>
In-Reply-To: <9089@nixpkgs.nixlore.dev>
References: <9089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9089#issuecomment-128161575
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure setting `--enable-fcmp=cli` disables the GTK interface of an optional component. Both clients gui (GTK3 and SDL) still exist and are different: it seems worth it to keep them both.
