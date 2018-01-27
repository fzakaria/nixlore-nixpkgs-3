From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Sat, 27 Jan 2018 12:35:20 +0000
Message-ID: <34028.c360982012@nixpkgs.nixlore.dev>
In-Reply-To: <34028@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#issuecomment-360982012
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb conflicts resolved! If you did a basic sanity check on the option renaming / deprecation part it's fine from my side, I just have never done that part before.

Attracting @alphor 's attention: Maybe you could test the data migration when it's on master, or directly using this branch, before 18.03 is released? It (obviously) worked fine for my data, but having an additional check with an independent setup would be nice.
