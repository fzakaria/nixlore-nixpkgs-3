From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sata: support SATA drive timeouts
Date: Wed, 27 Dec 2017 11:46:03 +0000
Message-ID: <33095.c354102153@nixpkgs.nixlore.dev>
In-Reply-To: <33095@nixpkgs.nixlore.dev>
References: <33095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33095#issuecomment-354102153
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure it belongs in the services.smartd namespace.

That's an excellent point. It should be under ```hardware``` instead. I'll take a look.
