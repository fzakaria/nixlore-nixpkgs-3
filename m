From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Mon, 10 Feb 2020 20:14:20 +0000
Message-ID: <79171.c584331712@nixpkgs.nixlore.dev>
In-Reply-To: <79171@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#issuecomment-584331712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would actually suggest going with `gettext = gettext-tools;` and letting Hydra tell us what is broken. And then based on that add the runtime where needed. And finally resolve the alias everywhere.
