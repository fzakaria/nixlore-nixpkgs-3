From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 24 Aug 2026 09:29:48 +0000
Message-ID: <525946.c5393284505@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#issuecomment-5393284505
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260824092948.afi70G4N0Z0Nwn1GBAmVJhjNdr2mnEJqk61n8FceUOI@z>

Will this PR be backported to nixos-26.05? If so I personally think it would be best to not backport the removal of outdated packages for the stable release. For that you might need to split each of your update commit into 2, one that only adds the new packages, and the other that removes the older one. Then we'll be able to backport only the new packages more easily.
