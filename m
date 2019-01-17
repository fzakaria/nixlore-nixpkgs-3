From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gap: install libgap, add packageSet option
Date: Thu, 17 Jan 2019 10:05:52 +0000
Message-ID: <54127.c455114738@nixpkgs.nixlore.dev>
In-Reply-To: <54127@nixpkgs.nixlore.dev>
References: <54127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54127#issuecomment-455114738
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would strongly recommend making the "default" be the set of autoloaded packages. While you can operate GAP with just GAPDoc, primgrp, SmallGrp and transgrp, that setup isn't well tested or debugged. Of course, offering it as an option for users who know what they are doing is reasonable, but it shouldn't be any kind of "default".
