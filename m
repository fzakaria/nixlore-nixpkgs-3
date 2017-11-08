From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: get rid of invalid `buildPhases` argument
Date: Wed, 08 Nov 2017 10:45:52 +0000
Message-ID: <31390.c342780196@nixpkgs.nixlore.dev>
In-Reply-To: <31390@nixpkgs.nixlore.dev>
References: <31390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31390#issuecomment-342780196
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer removing them, as apparently running the other phases causes no harm and all of these are missing the `fixupPhase` which should always be included IMHO
