From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 16:06:38 +0000
Message-ID: <82371.c598271878@nixpkgs.nixlore.dev>
In-Reply-To: <82371@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371#issuecomment-598271878
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, in theory we could upgrade Graphite by multiple versions and fix it that way. I tried briefly but the derivations are quite complex and I wasn't confident I could fix it.

Combined with the fact that it's been alerting for >1y about security vulnerabilities and nobody decided to fix it then... I decided that probably means nobody on NixOS is using graphite, so removal sounded better.

If you get a new version going, please cc me on the PR and I can help review.
