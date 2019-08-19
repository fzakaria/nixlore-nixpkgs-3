From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mox3: disabling tests
Date: Mon, 19 Aug 2019 15:11:34 +0000
Message-ID: <66930.c522620840@nixpkgs.nixlore.dev>
In-Reply-To: <66930@nixpkgs.nixlore.dev>
References: <66930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66930#issuecomment-522620840
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing test dependencies is indeed the preferred solution, however, as you're not the maintainer I can understand you don't want to add those expressions. Here users of the package (including reverse dependencies) may want to take a role https://github.com/NixOS/ofborg/issues/387.
