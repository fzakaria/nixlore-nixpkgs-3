From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Mon, 19 Nov 2018 06:05:29 +0000
Message-ID: <50665.c439781286@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-439781286
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand correctly that nixpkgs-update tracks Repology, i.e. never allows us to notice and update before some other repo does?

Yes, but adding more backends is something we need to do anyway, if we want changelog support. Repology does not track changes.
