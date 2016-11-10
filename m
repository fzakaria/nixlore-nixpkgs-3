From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackage.seewave can't find libsndfile
Date: Thu, 10 Nov 2016 18:25:39 +0000
Message-ID: <20308.c259767625@nixpkgs.nixlore.dev>
In-Reply-To: <20308@nixpkgs.nixlore.dev>
References: <20308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20308#issuecomment-259767625
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likely seewave needs libsndfile.out instead of libsndfile which points to libsndfile.bin
