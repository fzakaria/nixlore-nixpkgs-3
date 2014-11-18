From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding rethinkdb-1.15
Date: Tue, 18 Nov 2014 00:16:58 +0000
Message-ID: <5017.c63401535@nixpkgs.nixlore.dev>
In-Reply-To: <5017@nixpkgs.nixlore.dev>
References: <5017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5017#issuecomment-63401535
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be possible to put these node packages to top-level node-packages?
> I hit the issue "use an older version" 3 times - so keeping it separate
> seems to be the best thing to do unless the top-level thing exposes an
> api: node_modules.force_version { 'package-a' = 2.0 } or such, and then
> maintaining that global list would be more likely to cause breakage in
> the future. I could be wrong.
