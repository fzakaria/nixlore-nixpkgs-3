From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.2.15 -> 0.2.17
Date: Wed, 30 Mar 2016 17:29:35 +0000
Message-ID: <14267.c203541247@nixpkgs.nixlore.dev>
In-Reply-To: <14267@nixpkgs.nixlore.dev>
References: <14267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14267#issuecomment-203541247
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel @domenkozar @bjornfor I might want to get this into 16.03. In 16.03 2.15 is the default version but 2.14 is used for numpy because of segmentation faults with 2.15. Unfortunately, 2.14 doesn't build as easily on newer CPU's (see #https://github.com/NixOS/nixpkgs/issues/13163). (And I've considered reverting to ATLAS but that takes ages to build so isn't an option in my opinion.)
